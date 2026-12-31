-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20127343, "Genex Ally Changer", function(c)
  c:continuous{
    range = { "monster" },
    description = "Once per turn, you can select 1 face-up monster on the field and declare 1 Attribute. The selected monster's Attribute becomes the declared Attribute until the End Phase.",
  }
end)
