-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24731453, "Snow Plow Hustle Rustle", function(c)
  c:trigger{
    range = { "hand" },
    speed = 1,
    event = "attack_declared",
    description = "When your opponent's monster declares a direct attack, while you control a card(s) in your Spell & Trap Zone: You can Special Summon this card from your hand, then destroy as many cards in your Spell & Trap Zone as possible, and if you do, inflict 200 damage to your opponent for each destroyed card.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damage", n = 200, who = "opponent" })
    end,
  }
end)
