-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98126725, "Shien's Advisor", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    mandatory = true,
    description = "If this card is Normal Summoned while you control a \"Six Samurai\" monster: Declare 1 Monster Type; while this card is face-up on the field, monsters with the declared Monster Type cannot declare an attack or be Special Summoned.",
    condition = function(g) return kit.self_ok(g, "card") and #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "six samurai" }, kind = "monster" } }, g) > 0 end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
