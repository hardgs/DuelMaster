-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40380686, "Baby Mudragon", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent to the GY as Synchro Material: You can declare 1 Type or Attribute, then target 1 Synchro Monster you control; it becomes the declared Type/Attribute, until the end of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", isSynchro = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
