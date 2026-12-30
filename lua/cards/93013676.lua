-- GENERATED from src/game/scripts/gen/93013676.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(93013676, "Maha Vailo", function(c)
  c:continuous{
    stat = { atk = function(g, t) return (#g:spellTraps(g.player).filter(function(st) return (g:flag(st, "equip") == t.uid) end) * 500) end },
    appliesTo = function(g, t) return (t.uid == g.card.uid) end,
    description = "This card gains 500 ATK for each Equip Card equipped to this card.",
  }
end)
