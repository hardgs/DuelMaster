-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28877100, "Defensive Tactics", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If you control a face-up \"Gladiator Beast\" monster: For the rest of this turn, monsters you control cannot be destroyed by battle, and any Battle Damage you take is reduced to 0. After this card resolves, put it on the bottom of your Deck.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "bottom" })
    end,
  }
end)
