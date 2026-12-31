-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2250266, "Morphtronic Staplen", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "If this card is destroyed by battle, the monster that destroyed this card loses 300 ATK.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "While in Defense Position: This card cannot be destroyed by battle." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      end
    end,
  }
end)
