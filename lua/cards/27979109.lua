-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27979109, "Gearbreed", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Draw Phase, instead of conducting your normal draw: You can add 1 Equip Spell from your Deck or GY to your hand. If you control an Equip Spell: You can place 1 FIRE Warrior monster or 1 Gemini monster from your GY on the bottom of your Deck; draw 1 card.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { kind = "spell" } }, g) > 0 end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
