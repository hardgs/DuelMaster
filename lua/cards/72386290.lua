-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72386290, "Focused Aquamirror", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 \"Gishki\" monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gishki" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the End Phase, if you control a WATER Ritual Monster: You can banish this card from your GY; Set 1 \"Aquamirror\" Spell/Trap directly from your Deck or GY, except \"Focused Aquamirror\".",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "aquamirror" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
