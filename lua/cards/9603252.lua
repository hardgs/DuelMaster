-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9603252, "Witchcrafter Vice-Madame", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a Spell Card or effect, or a non-Fusion Spellcaster monster effect, is activated (Quick Effect): You can activate 1 of these effects (but you can only use each effect of \"Witchcrafter Vice-Madame\" once per turn).",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Destroy 1 card on the field.", "Special Summon 1 Level 6 or lower \"Witchcrafter\" monster from your hand or Deck.", "Add 1 \"Witchcrafter\" Spell/Trap from your GY to your hand." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      end
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "witchcrafter" }, kind = "monster", levelMax = 6 }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
      if opt == 3 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { names = { "witchcrafter" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
