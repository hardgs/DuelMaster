// GENERATED from 73046708.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(73046708, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Target 1 face-up monster you control and 1 Xyz Monster in your GY; equip that monster from your GY to that monster on the field as an Equip Spell with these effects.",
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
          kind: "monster",
          isXyz: true,
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Change the equipped monster's ATK to this card's ATK.", "The equipped monster gains this card's Attribute.", "At the end of the Damage Step, if the equipped monster attacked: You can send th"], "Choose an effect");
      if ((opt === 3)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
        await kit_op(g, {
          op: "addProp",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          prop: "attack_twice",
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Armored Xyz" });
