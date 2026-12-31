-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5325155, "Tsukahagi, the Poisonous Mayakashi", function(c)
  c:ignition{
    range = { "monster" },
    description = "If a \"Mayakashi\" monster(s) in your possession, except \"Tsukahagi, the Poisonous Mayakashi\", is destroyed by battle or an opponent's card effect, while this card is in the GY: You can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
