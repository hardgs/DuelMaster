-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63679166, "Throne of the Archfiends", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Ritual Summon 1 \"Archfiend\" Ritual Monster from your hand, face-up Extra Deck, GY, or banishment, by Tributing monsters from your hand or field whose total Levels equal or exceed its Level. During the Standby Phase, if you have \"Archfiend Emperor\" in your face-up Extra Deck: You can add this card fr",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
