-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74431740, "Assault Reboot", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute 1 \"/Assault Mode\" monster; Special Summon 1 \"/Assault Mode\" monster from your Deck with a different name in Defense Position, ignoring its Summoning conditions.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "/assault mode" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "/assault mode" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY, then target any number of cards in your GY, with different names, that are \"Assault Mode Activate\" and/or specifically list \"Assault Mode Activate\" in their text, except \"Assault Reboot\"; shuffle them into the Deck.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 99, all = true }, where = "grave", who = "me", filter = { names = { "assault mode activate", "assault reboot" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
