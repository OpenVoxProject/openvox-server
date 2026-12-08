# Changelog

All notable changes to this project will be documented in this file.

## [9.3.0](https://github.com/openvoxproject/openvox-server/tree/9.3.0) (2026-12-08)

[Full Changelog](https://github.com/openvoxproject/openvox-server/compare/9.2.0...9.3.0)

**Implemented enhancements:**

- Log CSR submissions with the requesting host's address [\#813](https://github.com/OpenVoxProject/openvox-server/pull/813) ([aro-lew](https://github.com/aro-lew))

**Merged pull requests:**

- Reject requests for certificates with trailing dots [\#828](https://github.com/OpenVoxProject/openvox-server/pull/828) ([Sharpie](https://github.com/Sharpie))
- Relax JRuby version test to allow any 10.1.x [\#817](https://github.com/OpenVoxProject/openvox-server/pull/817) ([Sharpie](https://github.com/Sharpie))
- Update to jruby-openssl 0.19.5 in non-FIPS builds [\#816](https://github.com/OpenVoxProject/openvox-server/pull/816) ([Sharpie](https://github.com/Sharpie))
- Test the Ruby HTTP client with ssl\_trust\_store [\#798](https://github.com/OpenVoxProject/openvox-server/pull/798) ([nmburgan](https://github.com/nmburgan))
- Vendor the FIPS build of jruby-openssl in the FIPS packages [\#792](https://github.com/OpenVoxProject/openvox-server/pull/792) ([nmburgan](https://github.com/nmburgan))
- Run BouncyCastle FIPS in approved-only mode in the FIPS packages [\#791](https://github.com/OpenVoxProject/openvox-server/pull/791) ([nmburgan](https://github.com/nmburgan))
- Depend on openvox-agent \>=9.4.0 [\#779](https://github.com/OpenVoxProject/openvox-server/pull/779) ([rwaffen](https://github.com/rwaffen))
- Build FIPS packages during release [\#769](https://github.com/OpenVoxProject/openvox-server/pull/769) ([Sharpie](https://github.com/Sharpie))

## [9.2.0](https://github.com/openvoxproject/openvox-server/tree/9.2.0) (2026-11-03)

[Full Changelog](https://github.com/openvoxproject/openvox-server/compare/9.1.1...9.2.0)

**Security fixes:**

- Depend on openvox-agent \>=9.3.0 [\#767](https://github.com/OpenVoxProject/openvox-server/pull/767) ([Sharpie](https://github.com/Sharpie))
- Update dependency org.openvoxproject:trapperkeeper-authorization to v2.5.0 \(main\) [\#764](https://github.com/OpenVoxProject/openvox-server/pull/764) ([renovate[bot]](https://github.com/apps/renovate))

**Merged pull requests:**

- Allow building with the dev branch of shared-actions [\#753](https://github.com/OpenVoxProject/openvox-server/pull/753) ([nmburgan](https://github.com/nmburgan))

## [9.1.1](https://github.com/openvoxproject/openvox-server/tree/9.1.1) (2026-10-29)

[Full Changelog](https://github.com/openvoxproject/openvox-server/compare/9.1.0...9.1.1)

**Implemented enhancements:**

- Depend on openvox-agent \>= 9.2.1 [\#729](https://github.com/OpenVoxProject/openvox-server/pull/729) ([bastelfreak](https://github.com/bastelfreak))

**Security fixes:**

- Update dependency org.openvoxproject:trapperkeeper-webserver to v12.1.2 \(main\) [\#743](https://github.com/OpenVoxProject/openvox-server/pull/743) ([renovate[bot]](https://github.com/apps/renovate))
- Update JOni to 2.2.8 [\#738](https://github.com/OpenVoxProject/openvox-server/pull/738) ([Sharpie](https://github.com/Sharpie))
- Update jackson updates to v2.21.8 \(main\) [\#721](https://github.com/OpenVoxProject/openvox-server/pull/721) ([renovate[bot]](https://github.com/apps/renovate))
- Update dependency org.ow2.asm:asm to v9.11.1 \(main\) [\#720](https://github.com/OpenVoxProject/openvox-server/pull/720) ([renovate[bot]](https://github.com/apps/renovate))

**Merged pull requests:**

- Add ring-jakarta-servlet to managed-dependencies [\#745](https://github.com/OpenVoxProject/openvox-server/pull/745) ([Sharpie](https://github.com/Sharpie))
- Manage Jackson CBOR and SMILE versions [\#741](https://github.com/OpenVoxProject/openvox-server/pull/741) ([Sharpie](https://github.com/Sharpie))
- Add managed dependency on JOni 2.2.7 [\#736](https://github.com/OpenVoxProject/openvox-server/pull/736) ([Sharpie](https://github.com/Sharpie))
- Build redhatfips-10 packages in PR testing [\#695](https://github.com/OpenVoxProject/openvox-server/pull/695) ([nmburgan](https://github.com/nmburgan))

## [9.1.0](https://github.com/openvoxproject/openvox-server/tree/9.1.0) (2026-10-14)

[Full Changelog](https://github.com/openvoxproject/openvox-server/compare/9.0.1...9.1.0)

**Implemented enhancements:**

- depend on openvox-agent 9.1.0 [\#713](https://github.com/OpenVoxProject/openvox-server/pull/713) ([bastelfreak](https://github.com/bastelfreak))
- Move the FIPS build to BouncyCastle FIPS 2.1  [\#684](https://github.com/OpenVoxProject/openvox-server/pull/684) ([nmburgan](https://github.com/nmburgan))

**Fixed bugs:**

- \[Bug\]: DNS broken in custom functions [\#693](https://github.com/OpenVoxProject/openvox-server/issues/693)
- Revert "Fix Resolv regression when querying IPv6 DNS servers" [\#694](https://github.com/OpenVoxProject/openvox-server/pull/694) ([bastelfreak](https://github.com/bastelfreak))

**Merged pull requests:**

- Adopt the shared Clojure release flow [\#716](https://github.com/OpenVoxProject/openvox-server/pull/716) ([nmburgan](https://github.com/nmburgan))
- Update Ruby Submodules for main branch [\#706](https://github.com/OpenVoxProject/openvox-server/pull/706) ([Sharpie](https://github.com/Sharpie))
- Bump ezbake to 4.2.1 [\#696](https://github.com/OpenVoxProject/openvox-server/pull/696) ([nmburgan](https://github.com/nmburgan))

## [9.0.1](https://github.com/openvoxproject/openvox-server/tree/9.0.1) (2026-10-02)

[Full Changelog](https://github.com/openvoxproject/openvox-server/compare/9.0.0-rc2...9.0.1)

**Merged pull requests:**

- Gate the gem subcommand test on FIPS mode [\#681](https://github.com/OpenVoxProject/openvox-server/pull/681) ([nmburgan](https://github.com/nmburgan))
- Smoke testing for PRs or local tests [\#679](https://github.com/OpenVoxProject/openvox-server/pull/679) ([nmburgan](https://github.com/nmburgan))

## [9.0.0-rc2](https://github.com/openvoxproject/openvox-server/tree/9.0.0-rc2) (2026-09-29)

[Full Changelog](https://github.com/openvoxproject/openvox-server/compare/9.0.0-rc1...9.0.0-rc2)

**Implemented enhancements:**

- allow primary to clean jrubies code cache after code deployment [\#640](https://github.com/OpenVoxProject/openvox-server/pull/640) ([marcusdots](https://github.com/marcusdots))

**Merged pull requests:**

- Add jruby-openssl to gem list [\#676](https://github.com/OpenVoxProject/openvox-server/pull/676) ([nmburgan](https://github.com/nmburgan))
- Use ezbake 4.2.0, declare supported Java versions, remove cruft [\#675](https://github.com/OpenVoxProject/openvox-server/pull/675) ([nmburgan](https://github.com/nmburgan))

## [9.0.0-rc1](https://github.com/openvoxproject/openvox-server/tree/9.0.0-rc1) (2026-09-09)

[Full Changelog](https://github.com/openvoxproject/openvox-server/compare/9.0.0-beta5...9.0.0-rc1)

**Breaking changes:**

- Update to EZbake 4.1.0 [\#628](https://github.com/OpenVoxProject/openvox-server/pull/628) ([Sharpie](https://github.com/Sharpie))

**Implemented enhancements:**

- packages: depend on openvox-agent \>= 9.0.0~rc1 [\#624](https://github.com/OpenVoxProject/openvox-server/pull/624) ([bastelfreak](https://github.com/bastelfreak))

**Fixed bugs:**

- \[Bug\]: JAVA\_ARGS missing some security flags required by newer JVMs [\#609](https://github.com/OpenVoxProject/openvox-server/issues/609)
- \[Bug\]: 200%+ regression in catalog compilation performance in OpenVox 9 betas [\#600](https://github.com/OpenVoxProject/openvox-server/issues/600)
- \[Bug\]: server log entries for 9.0.0~beta2 when a catalog is compiled [\#552](https://github.com/OpenVoxProject/openvox-server/issues/552)
- Use StandardErrorLogger for ruby subcommands [\#614](https://github.com/OpenVoxProject/openvox-server/pull/614) ([Sharpie](https://github.com/Sharpie))
- Add missing JRuby security flags for Java 21+ [\#613](https://github.com/OpenVoxProject/openvox-server/pull/613) ([corporate-gadfly](https://github.com/corporate-gadfly))
- Revert "Inform trapperkeeper about service readiness" [\#610](https://github.com/OpenVoxProject/openvox-server/pull/610) ([bastelfreak](https://github.com/bastelfreak))

**Merged pull requests:**

- Clean up obsolete Slf4jLogger configuration [\#629](https://github.com/OpenVoxProject/openvox-server/pull/629) ([Sharpie](https://github.com/Sharpie))

## [9.0.0-beta5](https://github.com/openvoxproject/openvox-server/tree/9.0.0-beta5) (2026-08-12)

[Full Changelog](https://github.com/openvoxproject/openvox-server/compare/9.0.0-beta4...9.0.0-beta5)

**Implemented enhancements:**

- Fall back to the vendored PEM CA bundle for the system trust store [\#558](https://github.com/OpenVoxProject/openvox-server/pull/558) ([silug](https://github.com/silug))

**Fixed bugs:**

- Fix the report authorization test's is\_pe? misfire [\#557](https://github.com/OpenVoxProject/openvox-server/pull/557) ([silug](https://github.com/silug))

**Merged pull requests:**

- Fix the filebucket read authorization test [\#556](https://github.com/OpenVoxProject/openvox-server/pull/556) ([silug](https://github.com/silug))

## [9.0.0-beta4](https://github.com/openvoxproject/openvox-server/tree/9.0.0-beta4) (2026-08-06)

[Full Changelog](https://github.com/openvoxproject/openvox-server/compare/9.0.0-beta3...9.0.0-beta4)

## [9.0.0-beta3](https://github.com/openvoxproject/openvox-server/tree/9.0.0-beta3) (2026-08-06)

[Full Changelog](https://github.com/openvoxproject/openvox-server/compare/9.0.0-beta2...9.0.0-beta3)

**Breaking changes:**

- Restrict filebucket reads to pp\_cli\_auth certificates [\#549](https://github.com/OpenVoxProject/openvox-server/pull/549) ([silug](https://github.com/silug))
- drop gettext from jruby gems [\#98](https://github.com/OpenVoxProject/openvox-server/pull/98) ([jcharaoui](https://github.com/jcharaoui))

**Implemented enhancements:**

- openvox-agent: require 9.0.0~beta2 [\#551](https://github.com/OpenVoxProject/openvox-server/pull/551) ([bastelfreak](https://github.com/bastelfreak))
- Rebrand Puppet Server -\> OpenVox Server in docs and comments [\#544](https://github.com/OpenVoxProject/openvox-server/pull/544) ([silug](https://github.com/silug))

**Fixed bugs:**

- \[Bug\]: '/etc/puppetlabs/puppetserver/conf.d' must exist and must be readable [\#515](https://github.com/OpenVoxProject/openvox-server/issues/515)
- fix: match pre-release tarballs by base version on upload [\#550](https://github.com/OpenVoxProject/openvox-server/pull/550) ([slauger](https://github.com/slauger))

## [9.0.0-beta2](https://github.com/openvoxproject/openvox-server/tree/9.0.0-beta2) (2026-07-27)

[Full Changelog](https://github.com/openvoxproject/openvox-server/compare/9.0.0-beta1...9.0.0-beta2)

**Breaking changes:**

- Update Jruby 10.0.6.0 to 10.1.1.0 \(MRI 3.4 -\> 4.0\) [\#525](https://github.com/OpenVoxProject/openvox-server/pull/525) ([renovate[bot]](https://github.com/apps/renovate))
- Depend on openvox-agent \>=9.0.0~beta1 [\#495](https://github.com/OpenVoxProject/openvox-server/pull/495) ([Sharpie](https://github.com/Sharpie))

**Fixed bugs:**

- \[Bug\]: 8.15.1 JRuby bump \(9.4.12.1 → 9.4.15.0\) breaks DNS resolution from within the server [\#535](https://github.com/OpenVoxProject/openvox-server/issues/535)
- Fix Resolv regression when querying IPv6 DNS servers [\#537](https://github.com/OpenVoxProject/openvox-server/pull/537) ([Sharpie](https://github.com/Sharpie))
- Ensure "gem install" works during FIPS builds [\#517](https://github.com/OpenVoxProject/openvox-server/pull/517) ([Sharpie](https://github.com/Sharpie))

**Security fixes:**

- Update dependency org.bouncycastle:bcpkix-jdk18on to v1.85 \(main\) [\#489](https://github.com/OpenVoxProject/openvox-server/pull/489) ([renovate[bot]](https://github.com/apps/renovate))

**Merged pull requests:**

- replace puppetlabs.com docs link with openvoxproject.org [\#519](https://github.com/OpenVoxProject/openvox-server/pull/519) ([corporate-gadfly](https://github.com/corporate-gadfly))
- Add acceptance test coverage for long certnames [\#509](https://github.com/OpenVoxProject/openvox-server/pull/509) ([Sharpie](https://github.com/Sharpie))

## [9.0.0-beta1](https://github.com/openvoxproject/openvox-server/tree/9.0.0-beta1) (2026-07-15)

[Full Changelog](https://github.com/openvoxproject/openvox-server/compare/8.13.0...9.0.0-beta1)

**Breaking changes:**

- JRUBY 10, YO [\#468](https://github.com/OpenVoxProject/openvox-server/pull/468) ([Sharpie](https://github.com/Sharpie))
- CI: Stop building on amazon-2  [\#349](https://github.com/OpenVoxProject/openvox-server/pull/349) ([bastelfreak](https://github.com/bastelfreak))
- CI: Stop building packages for Debian 11 & 12 [\#343](https://github.com/OpenVoxProject/openvox-server/pull/343) ([bastelfreak](https://github.com/bastelfreak))
- Mark java 25 as supported & Drop support for Java 17 [\#336](https://github.com/OpenVoxProject/openvox-server/pull/336) ([bastelfreak](https://github.com/bastelfreak))
- remove pe\_serverversion fact [\#247](https://github.com/OpenVoxProject/openvox-server/pull/247) ([corporate-gadfly](https://github.com/corporate-gadfly))
- Update to jetty12 [\#217](https://github.com/OpenVoxProject/openvox-server/pull/217) ([austb](https://github.com/austb))

**Implemented enhancements:**

- Inform trapperkeeper about service readiness [\#465](https://github.com/OpenVoxProject/openvox-server/pull/465) ([bastelfreak](https://github.com/bastelfreak))
- exclude jruby windows binaries and rdoc artifacts from uberjar [\#321](https://github.com/OpenVoxProject/openvox-server/pull/321) ([corporate-gadfly](https://github.com/corporate-gadfly))
- Support podman in tasks/build.rake [\#227](https://github.com/OpenVoxProject/openvox-server/pull/227) ([gregorynisbet-google](https://github.com/gregorynisbet-google))

**Fixed bugs:**

- \[Bug\]: Race condition in JRuby startup leads to flakyness in OpenVox Server tests [\#414](https://github.com/OpenVoxProject/openvox-server/issues/414)
- \[Bug\]: Don't include jruby-openssl as a vendored gem as JRuby 10.0.6.0+ / 9.4.15.0 include it as a dependency [\#366](https://github.com/OpenVoxProject/openvox-server/issues/366)
- \[Bug\]: Update to 8.13.0 breaks ruby function openssl EC use [\#322](https://github.com/OpenVoxProject/openvox-server/issues/322)
- \[Bug\]: Uninstalling openvox-server on SLES 15.7 not possible [\#245](https://github.com/OpenVoxProject/openvox-server/issues/245)
- \[Bug\]: Installation of openvox-server using package resource fails \(partly\) on SLES 15.7 [\#244](https://github.com/OpenVoxProject/openvox-server/issues/244)
- \[Maintenance\]: Performance issues with ring-core 1.15.x need investigation [\#197](https://github.com/OpenVoxProject/openvox-server/issues/197)
- Fix Jolokia 2.x configuration [\#377](https://github.com/OpenVoxProject/openvox-server/pull/377) ([Sharpie](https://github.com/Sharpie))
- isolate SLES RPM macros in /opt/suse-rpm-macros [\#346](https://github.com/OpenVoxProject/openvox-server/pull/346) ([corporate-gadfly](https://github.com/corporate-gadfly))
- Download SLES RPM macros to aid in expansion of macros [\#344](https://github.com/OpenVoxProject/openvox-server/pull/344) ([corporate-gadfly](https://github.com/corporate-gadfly))
- add jruby-openssl 0.16.0 to vendored gems [\#324](https://github.com/OpenVoxProject/openvox-server/pull/324) ([corporate-gadfly](https://github.com/corporate-gadfly))

**Security fixes:**

- Upgrade concurrent-ruby 1.3.5-\>1.3.7 [\#435](https://github.com/OpenVoxProject/openvox-server/pull/435) ([Sharpie](https://github.com/Sharpie))
- Upgrade JRuby 9.4.12.1-\>9.4.15.0 [\#434](https://github.com/OpenVoxProject/openvox-server/pull/434) ([Sharpie](https://github.com/Sharpie))
- Update jackson updates to v2.21.5 \(main\) [\#430](https://github.com/OpenVoxProject/openvox-server/pull/430) ([renovate[bot]](https://github.com/apps/renovate))

**Closed issues:**

- \[Doc\] Issues link is dead following Perforce doc change [\#17](https://github.com/OpenVoxProject/openvox-server/issues/17)

**Merged pull requests:**

- Build JARs with Java version based on branch [\#483](https://github.com/OpenVoxProject/openvox-server/pull/483) ([Sharpie](https://github.com/Sharpie))
- acceptance: Run tests against Postgres 17 [\#479](https://github.com/OpenVoxProject/openvox-server/pull/479) ([Sharpie](https://github.com/Sharpie))
- Update acceptance tests for compatibility with latest OpenVox 9 [\#470](https://github.com/OpenVoxProject/openvox-server/pull/470) ([Sharpie](https://github.com/Sharpie))
- fix regex to accept 3 multi-digit version string [\#469](https://github.com/OpenVoxProject/openvox-server/pull/469) ([corporate-gadfly](https://github.com/corporate-gadfly))
- ci: enable auto-merge for renovate [\#440](https://github.com/OpenVoxProject/openvox-server/pull/440) ([rwaffen](https://github.com/rwaffen))
- renovate: set automergeStrategy [\#425](https://github.com/OpenVoxProject/openvox-server/pull/425) ([bastelfreak](https://github.com/bastelfreak))
- Explicitly check out main branch during backports [\#379](https://github.com/OpenVoxProject/openvox-server/pull/379) ([Sharpie](https://github.com/Sharpie))
- Add arm64 support to acceptance [\#374](https://github.com/OpenVoxProject/openvox-server/pull/374) ([jpartlow](https://github.com/jpartlow))
- CI: test building on Fedora 44 [\#348](https://github.com/OpenVoxProject/openvox-server/pull/348) ([bastelfreak](https://github.com/bastelfreak))
- Readd workflow to backport PRs [\#347](https://github.com/OpenVoxProject/openvox-server/pull/347) ([bastelfreak](https://github.com/bastelfreak))
- Dockerfile: Dont install vim & Replace java-21-openjdk-devel-\>java-21-openjdk-headless [\#345](https://github.com/OpenVoxProject/openvox-server/pull/345) ([bastelfreak](https://github.com/bastelfreak))
- feat: simplify container build by using ADD, list packages more readable [\#342](https://github.com/OpenVoxProject/openvox-server/pull/342) ([rwaffen](https://github.com/rwaffen))
- CI: Add Java 25 [\#335](https://github.com/OpenVoxProject/openvox-server/pull/335) ([bastelfreak](https://github.com/bastelfreak))
- Provide --format='{{json .ID}}' when listing docker images. [\#332](https://github.com/OpenVoxProject/openvox-server/pull/332) ([gregorynisbet-google](https://github.com/gregorynisbet-google))
- build: Switch to alma 10 / Java 21 / system Ruby [\#330](https://github.com/OpenVoxProject/openvox-server/pull/330) ([bastelfreak](https://github.com/bastelfreak))
- Use Ruby 4 for builder image and cache it [\#311](https://github.com/OpenVoxProject/openvox-server/pull/311) ([nmburgan](https://github.com/nmburgan))
- Migrate config to use trapperkeeper-webserver [\#299](https://github.com/OpenVoxProject/openvox-server/pull/299) ([nmburgan](https://github.com/nmburgan))
- Update acceptance descriptions and defaults for OpenVox 9 [\#297](https://github.com/OpenVoxProject/openvox-server/pull/297) ([nmburgan](https://github.com/nmburgan))
- Target openvox9 platform for main branch [\#296](https://github.com/OpenVoxProject/openvox-server/pull/296) ([nmburgan](https://github.com/nmburgan))



\* *This Changelog was automatically generated by [github_changelog_generator](https://github.com/github-changelog-generator/github-changelog-generator)*
