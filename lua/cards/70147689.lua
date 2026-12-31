-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70147689, "Ancient Gear Fortress", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "During the turn they were Normal or Special Summoned, your opponent cannot target \"Ancient Gear\" monsters you control with card effects, and they cannot be destroyed by your opponent's card effects. Your opponent cannot activate cards or effects in response to the activation of \"Ancient Gear\" cards ",
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    description = "If this card is destroyed in the Spell & Trap Zone: You can Special Summon 1 \"Ancient Gear\" monster from your hand or Graveyard, also you cannot Special Summon monsters for the rest of this turn, except \"Ancient Gear\" monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "ancient gear" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
