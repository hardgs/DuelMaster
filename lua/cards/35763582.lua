-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35763582, "Lunalight Silver Hound", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY by card effect: You can Special Summon 1 \"Lunalight\" monster from your Deck, except \"Lunalight Silver Hound\", but you cannot Special Summon from the Extra Deck, except \"Lunalight\" monsters, while you control that face-up monster.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "lunalight" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:quick{
    range = { "grave" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a Spell/Trap Card or effect is activated on the field (Quick Effect): You can banish this card and 1 \"Lunalight\" Fusion Monster from your GY; negate the activation.",
    condition = function(g) return (g.chainLink ~= nil) end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate" })
    end,
  }
end)
