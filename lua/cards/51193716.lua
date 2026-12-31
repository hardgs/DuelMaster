-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51193716, "Super Critical", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can add 1 card with an effect that requires a die roll from your Deck to your hand. Once per Chain per player, if either player rolls a 1 for a card effect's die roll (except during the Damage Step): They can activate 1 of these effects; \u{25cf} They destroy up to 3 monste",
    operation = function(g)
      local opt = g:selectOption(g.player, { "They destroy 1 monster their opponent controls, and if they do, they negate the ", "They Special Summon 1 monster from their GY." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "permanent" })
      end
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
