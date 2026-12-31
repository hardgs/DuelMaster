-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23133136, "Ars Magna Elfnote", function(c)
  c:continuous{
    range = { "monster" },
    description = "Your linked monsters gain 300 ATK for each different Monster Type on the field.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase: You can send to the GY, or banish, 1 card you control, then you can return 1 monster on the field to the hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "hand", "grave" },
    description = "You can banish this card from your GY; Special Summon 1 \"Elfnote\" monster from your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "elfnote" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
