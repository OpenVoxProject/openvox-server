#!/usr/bin/env bash

set -x
set -e

install_gems () {
  gem_file=$1
  additional_args=$2

  gem_list=()
  while read LINE
  do
    # Skip lines with comments.
    [[ $LINE == "#"* ]] && continue
    gem_name=$(echo $LINE |awk '{print $1}')
    gem_version=$(echo $LINE |awk '{print $2}')
    # FIPS builds install the FIPS build of jruby-openssl at the end instead.
    [[ $fips_build == true && $gem_name == jruby-openssl ]] && continue
    gem_list+=("$gem_name:$gem_version")
  done < $gem_file

  # Return early if no gems in file.
  [[ "${#gem_list[@]}" -eq 0 ]] && return

  jruby_gem install ${additional_args:+"$additional_args"} --no-document "${gem_list[@]}"
}

# Runs the gem command of the server's JRuby with the gem home in jruby.conf.
jruby_gem () {
  # JRuby Gem Install requires the non-FIPS BouncyCastle libraries, and only
  # the non-FIPS libraries, to be present on the classpath. jruby-openssl 0.19+
  # fails to load without bcutil and fails HTTPS connections without bctls.
  gem_install_jars=(ext/classpath-jars/{bcpkix,bcprov,bctls,bcutil}-jdk18on-*.jar)

  java -cp "$(IFS=:; echo "${gem_install_jars[*]}"):puppet-server-release.jar" clojure.main -m puppetlabs.puppetserver.cli.gem --config jruby.conf -- "$@"
}

SOURCE="${BASH_SOURCE[0]}"
while [ -h "$SOURCE" ]; do # resolve $SOURCE until the file is no longer a symlink
  DIR="$( cd -P "$( dirname "$SOURCE" )" && pwd )"
  SOURCE="$(readlink "$SOURCE")"
  [[ $SOURCE != /* ]] && SOURCE="$DIR/$SOURCE" # if $SOURCE was a relative symlink, we need to resolve it relative to the path where the symlink file was located
done
DIR="$( cd -P "$( dirname "$SOURCE" )" && pwd )"

# FIPS builds stage the BouncyCastle FIPS jars.
fips_build=false
if [ -e ext/classpath-jars/bc-fips-*.jar ]; then
  fips_build=true
fi

echo "Installing JRuby vendor gems"
cat "${DIR}/jruby-gem-list.txt"

echo "jruby-puppet: { gem-home: ${DESTDIR}/opt/puppetlabs/server/data/puppetserver/vendored-jruby-gems }" > jruby.conf

install_gems "${DIR}/jruby-gem-list.txt"

echo "Installing JRuby Standard Library gems"
cat "${DIR}/jruby-stdlib-gem-list.txt"

echo "jruby-puppet: { gem-home: ${DESTDIR}/opt/puppetlabs/server/data/puppetserver/vendored-jruby-gems }" > jruby.conf

install_gems "${DIR}/jruby-stdlib-gem-list.txt"

# We need to ignore dependencies to prevent puppetserver-ca from being installed
# with facter2 (from gem dependency resolution) and facter3 (from puppet-agent packages)
# If puppetserver ever loses its dependency on puppet-agent or if puppet-agent ever loses
# facter, this will probably explode.
#
# Unfortunately, even with well-crafted `GEM_HOME`, installing the puppetserver-ca gem
# with `--minimal-deps` or `--conservative` does in fact update dependencies even if they're
# satisfied by already-installed gems. So, `--ignore-dependencies` is our best option here.
# Sorry.
# - Morgan, 04-29-2019
echo "Installing MRI vendor gems (with '--ignore-dependencies')"
cat "${DIR}/mri-gem-list-no-dependencies.txt"

echo "jruby-puppet: { gem-home: ${DESTDIR}/opt/puppetlabs/puppet/lib/ruby/vendor_gems }" > jruby.conf

install_gems "${DIR}/mri-gem-list-no-dependencies.txt" "--ignore-dependencies"

if [[ $fips_build == true ]]; then
  # The FIPS build of jruby-openssl has the name of the regular gem and is only
  # published at gem.coop. RubyGems can't install it from there by name, because
  # gem.coop doesn't serve the gemspec files that gem install asks for.
  echo "Installing the FIPS build of jruby-openssl"
  fips_version=$(awk '{print $2}' "${DIR}/jruby-gem-list-fips.txt")
  curl -fsSL -o jruby-openssl-fips.gem "https://gem.coop/@jossl-fips/gems/jruby-openssl-${fips_version}-java.gem"

  echo "jruby-puppet: { gem-home: ${DESTDIR}/opt/puppetlabs/server/data/puppetserver/vendored-jruby-gems }" > jruby.conf

  # A JVM without the FIPS security properties can't load OpenSSL once this
  # gem is on its gem path, so this is the last JRuby run.
  jruby_gem install --local --no-document jruby-openssl-fips.gem
fi
