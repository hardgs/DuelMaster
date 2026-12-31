-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4008212, "Break the Destiny", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Target 1 Level 8 or higher \"Destiny HERO\" monster, or 1 \"Destiny End Dragoon\", you control; destroy it, and if you do, your opponent skips their next Main Phase 1.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "destiny hero", "destiny end dragoon" }, kind = "monster", levelMin = 8 } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can banish this card from your GY; add 1 Spell/Trap from your Deck to your hand that specifically lists a \"Destiny HERO\" monster's card name or \"Destiny End Dragoon\" in its text, except \"Break the Destiny\".",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
