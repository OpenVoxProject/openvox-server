(ns puppetlabs.services.jruby.jruby-version-test
  (:require [clojure.string :as str]
            [clojure.test :refer [deftest is testing]])
  (:import (org.jruby.runtime Constants)))

(deftest jruby-base-version-test
  (testing "the org.jruby/jruby-base dependency pulled in via jruby-utils -> jruby-deps is from the expected release series"
    (is (str/starts-with? Constants/VERSION "10.1"))))
