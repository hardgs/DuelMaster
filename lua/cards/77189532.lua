-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77189532, "Rokket Coder", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card would be used for the Link Summon of a \"Borrel\" monster, you can treat this card as a Dragon. You can only use each of the following effects of \"Rokket Coder\" once per turn. If a Cyberse monster you control would be used as Link Material for a \"Code Talker\" monster, this card in your ha",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
