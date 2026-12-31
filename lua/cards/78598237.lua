-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78598237, "Vaalmonica Intonare", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Apply 1 of these effects. Unless you have a \"Vaalmonica\" card in your Pendulum Zone, your opponent chooses the effect.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Gain 500 LP, then if you have any monsters in your GY that can be Special Summon", "Take 500 damage, then you can add 1 Level 4 monster from your GY to your hand." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
      if opt == 2 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster", level = 4 }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
