-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93238626, "Don Thousand's Throne", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    description = "During each of your opponent's End Phases: Gain Life Points equal to the number of times you took battle damage this turn x 500. When a \"Number\" monster you control is targeted for an attack, except \"Number C\" monsters: You can send this card to the Graveyard; negate the attack, then Special Summon,",
    condition = function(g) return g.phase == "end" and (not g.isMyTurn) end,
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
