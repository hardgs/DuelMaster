-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89362180, "Skelesaurus", function(c)
  c:ignition{
    range = { "monster" },
    description = "While this card is a Normal Monster on the field, you can Normal Summon it to have it become an Effect Monster with these effects.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When this card destroys an opponent's monster by battle and sends it to the Graveyard: You can Special Summon that monster to your field in Defense Position, and if you do, it becomes Zombie-Type.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
