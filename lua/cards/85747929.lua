-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85747929, "Galaxy Photon Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "Other LIGHT monsters you control gain 500 ATK.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ attribute = "LIGHT", kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can detach 1 material from this card; either add 1 \"Photon\" or \"Galaxy\" card from your Deck to your hand, or send it to the GY.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "photon", "galaxy" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If a LIGHT monster(s) is Special Summoned to your field (except during the Damage Step): You can target 1 of those monsters; its Level becomes 4 or 8 until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "target", n = { min = 1, max = 99, all = true } }, value = 4, dur = "end_turn" })
    end,
  }
end)
