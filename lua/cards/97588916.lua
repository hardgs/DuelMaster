-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97588916, "Deskbot 007", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 500 ATK for each \"Deskbot\" card in your Graveyard.",
    stat = { atk = function(g, t) return 500 * #kit.candidates({ t = "cards", who = "me", where = "grave", filter = { names = { "deskbot" } } }, g) end },
  }
  c:continuous{
    range = { "monster" },
    description = "If this card attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    props = { "piercing" },
  }
end)
