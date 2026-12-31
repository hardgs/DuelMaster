-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16947147, "Speedroid Menko", function(c)
  c:trigger{
    range = { "hand" },
    speed = 1,
    event = "attack_declared",
    description = "When an opponent's monster declares a direct attack while this card is in your hand: You can Special Summon this card in Attack Position, and if you do, change all face-up monsters your opponent controls to Defense Position.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
