-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74458486, "Covering Fire", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 2,
    event = "damage_step",
    mandatory = true,
    description = "During the Damage Step, while an opponent's monster is attacking a monster you control: Target 1 other face-up monster you control; your attacked monster gains ATK equal to that target's ATK during the Damage Step only.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = true, excludeSelf = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
