-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22318971, "Uni-Horned Familiar", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this face-up Defense Position card is selected as an attack target, you can remove from play 1 monster you control other than this card to remove this card from play. The attacking monster must attack. During your next Standby Phase, if this card was removed from play by this effect, this card ",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
