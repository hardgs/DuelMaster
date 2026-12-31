// GENERATED from 23219323.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(23219323, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Unaffected by your opponent's activated monster effects.",
    props: ["indestructible_effect"],
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "destroyed",
    description: "If this card is destroyed: You can target 1 \"Junk Warrior\" in your GY; return it to the Extra Deck, then you can Special Summon it (this is treated as a Synchro Summon).",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["junk warrior"],
          race: "Warrior",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "shuffle",
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Junk Warrior/Assault Mode" });
