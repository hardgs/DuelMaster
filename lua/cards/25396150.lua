-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25396150, "Amazoness Hall", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can take 1 \"Amazoness\" monster from your GY or your face-up Extra Deck, and either add it to your hand or (if it is a Pendulum Monster) place it in your Pendulum Zone. If a monster(s) is Special Summoned to your opponent's field while you control an \"Amazoness\" Monst",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "amazoness" }, kind = "monster" } }, g) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
