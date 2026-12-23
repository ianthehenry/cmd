# This assumes spork for janet-pm but it is NOT a dependency.
(use @install-time-syspath/spork/declare-cc)
(import @install-time-syspath/spork/sh)
#(import @install-time-syspath/spork/path)

# pull info.jdn so we don't duplicate symbols there and
# in declare-project below
(def info (-?> "./info.jdn" slurp parse))

(declare-project
  :name (info :name)
  :description (info :description)
  :author (info :author)
  :license (info :license)
  :url (info :url)
  :repo (info :repo))

(declare-source
  :prefix "cmd"
  :source
    ["src/arg-parser.janet"
      "src/bridge.janet"
      "src/help.janet"
      "src/init.janet"
      "src/param-parser.janet"
      "src/util.janet"])

# this requires you to be in your virtual-env but now you can
# `janet-pm test`
(defn check [&]
  (build)
  (sh/exec "cram" "--shell=/usr/local/bin/bash" "tests"))
