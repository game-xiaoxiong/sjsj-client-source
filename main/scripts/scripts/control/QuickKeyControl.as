package control
{
   import Loading.LoadingConf;
   import cfg.Global;
   import cfg.staticCFG;
   import common.php_interface.JsUtil;
   import control.data.DataBackpackControl;
   import control.gp.GPControl;
   import control.map.MapTransportControl;
   import control.player.me.SkillMeActControl;
   import control.render.RenderContainerControl;
   import control.test.TestSuonaControl;
   import control.ui.ChatControl;
   import cookie.CacheData;
   import data.AbsIconData;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import debug.MovieClipCapture;
   import debuge.DebugeManage;
   import debuge.GMCommand.Control.CommandModule;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.utils.Dictionary;
   import func.barracks.godCamp.GodCampControl;
   import func.barracks.godCamp.ui.GodCampPanel;
   import func.emojiSystem.EmojiSystemControl;
   import func.fakeWolong.FakeWolongModule;
   import func.fashionRoom.FashionRoomControl;
   import func.soulSkin.SoulSkinModule;
   import func.sportGameThird.SportGameThirdControl;
   import net.protocol.fight.Send;
   import net.protocol.soul.Send;
   import ui.PopUpControl;
   import ui.backpack.BackpackControl;
   import ui.log.LogManager;
   import ui.options.OptionsControl;
   import ui.profile.RoleInfoManager;
   import ui.prompt.PromptControl;
   import ui.setting.value.GameSetMemoryData;
   import ui.story.StoryAnimationControl;
   import utils.HashMap;
   
   public class QuickKeyControl implements IQuickKeyControl
   {
      
      private static var m_quick:QuickKeyControl;
      
      public static var g_status:int = 0;
      
      private static const ITEM_FORBIDDEN_QUICK:Dictionary = new Dictionary();
      
      private var m_quickKeys:HashMap = new HashMap();
      
      private var m_lastKeyCode:int;
      
      public var g_oneDirect:Boolean;
      
      public var m_pressCount:int = 0;
      
      private var m_showArr:Array = [];
      
      public function QuickKeyControl()
      {
         super();
         readQuickKeyDeploy("");
         var _loc1_:Array = new Array(22018,22017,22016,22015,12141,12091,12054,12052,12046,12037,12034,12033,12032,12031,12030,12029,12028,12027);
         for each(var _loc2_:int in _loc1_)
         {
            ITEM_FORBIDDEN_QUICK[_loc2_] = 1;
         }
      }
      
      public static function getInstance() : QuickKeyControl
      {
         if(!m_quick)
         {
            m_quick = new QuickKeyControl();
         }
         return m_quick;
      }
      
      public static function IsForbiddenQuick(param1:int) : Boolean
      {
         return ITEM_FORBIDDEN_QUICK[param1] == 1;
      }
      
      public function get quickKeys() : HashMap
      {
         return this.m_quickKeys;
      }
      
      public function checkInside(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:AbsIconData = null;
         _loc2_ = 0;
         while(_loc2_ <= 16)
         {
            _loc3_ = m_quickKeys.getValue(_loc2_);
            if(_loc3_)
            {
               if(_loc3_ is PropBaseData && PropBaseData(_loc3_).itemId == param1)
               {
                  return true;
               }
               if(_loc3_ is SkillData && SkillData(_loc3_).id == param1)
               {
                  return true;
               }
            }
            _loc2_++;
         }
         return false;
      }
      
      public function onKeyDown(param1:int) : void
      {
         if(GameData.me.soulID == 10010)
         {
            return;
         }
         specialKeyDeal(param1);
         uiKeyDeal(param1);
         if(!usePropByQuickKey(param1))
         {
            if(SportGameThirdControl.getInstance().checkIsTreasurePass() || SportGameThirdControl.getInstance().checkRedPacketCollect())
            {
               SportGameThirdControl.getInstance().receiveKeycode(param1);
               return;
            }
            if(!SkillMeActControl.getInstance().buffReleaseTempSkill || param1 == KeyControl.gAttack_7Code)
            {
               SkillMeActControl.getInstance().keyDownToCastSkill(param1);
            }
         }
      }
      
      private function onSwitchMapClearAnimation(param1:GameEvent) : void
      {
         StoryAnimationControl.getInstance().clear();
      }
      
      public function putStr(param1:String) : void
      {
         m_showArr.push(param1);
      }
      
      public function showStr() : void
      {
         while(m_showArr.length > 0)
         {
            trace(m_showArr.pop().toString());
         }
      }
      
      private function specialKeyDeal(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Boolean = false;
         var _loc2_:Object = JsUtil.getUrlParamsObject();
         if(_loc2_ && _loc2_.hasOwnProperty("inside"))
         {
            _loc4_ = true;
         }
         switch(param1)
         {
            case 37:
            case 38:
            case 39:
            case 40:
               FashionRoomControl.getInstance().moveFashionCell(param1);
               break;
            case 109:
               if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer))
               {
                  MovieClipCapture.stopOrStart();
               }
               break;
            case 110:
               if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer))
               {
                  MapTransportControl.getInstance().addTransportShow(Global.g_ResourcesManager.getResForDisObj("NewInterface_LightAppear_Mc"));
               }
               break;
            case 107:
               if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer))
               {
                  FakeWolongModule.getInstance().receiveNewData(2);
               }
               break;
            case 96:
               if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer) || _loc4_)
               {
                  CommandModule.getInstance().openDynamicCheckPanel();
               }
               break;
            case 97:
               break;
            case 98:
               if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer))
               {
                  TestSuonaControl.getInstance().openPanel();
               }
               break;
            case 99:
               if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer))
               {
                  _loc3_ = (GameData.me.curPassTitle + 1) % 5;
                  GameData.me.curPassTitle = _loc3_;
               }
               break;
            case 100:
               if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer))
               {
                  RenderContainerControl.getInstance().changeAllSpeed(0);
                  RenderContainerControl.getInstance().changeOneSpeed(GameData.me,1);
               }
               break;
            case 101:
               if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer))
               {
                  RenderContainerControl.getInstance().changeAllSpeed(1);
               }
               break;
            case 102:
            case 17:
               if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer) || _loc4_)
               {
                  CommandModule.getInstance().openCommandPanel();
               }
               break;
            case 103:
               if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer))
               {
                  CacheData.getInstance().clearAllCache();
                  CacheData.getInstance().hasShowMoon = false;
                  CacheData.getInstance().tenguStoryIndex = 0;
               }
               break;
            case 104:
               break;
            case 105:
               if(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer)
               {
               }
               break;
            case 36:
               LogManager.showLog();
               break;
            case 33:
               DebugeManage.showPositionPanel();
               break;
            case 34:
               DebugeManage.setFPS();
               break;
            case 9:
               if(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer)
               {
               }
               break;
            case 13:
               if(GodCampControl.getInstance().getGodCampPanel("MainView").isPopUp)
               {
                  (GodCampControl.getInstance().getGodCampPanel("MainView") as GodCampPanel).setTextFocus();
               }
               else if(!ChatControl.getInstance().isInputFocus())
               {
                  ChatControl.getInstance().setInputFocus();
               }
               else
               {
                  ChatControl.getInstance().onEnterSend(true);
               }
               break;
            case KeyControl.gEmojiCode:
               if(EmojiSystemControl.getInstance().checkInCoolTime())
               {
                  return;
               }
               if(EmojiSystemControl.getInstance().selected == 1)
               {
                  RoleInfoManager.showEmojiPanel(!RoleInfoManager.checkShowEmoji());
               }
               else if(staticCFG.isCommonArea() || Boolean(staticCFG.isHideScene()))
               {
                  RoleInfoManager.showEmojiPanel(!RoleInfoManager.checkShowEmoji());
               }
         }
      }
      
      public function resetLastKeyCode() : void
      {
         this.m_lastKeyCode = -1;
      }
      
      private function uiKeyDeal(param1:int) : void
      {
         if(!GameData.me)
         {
            return;
         }
         if(staticCFG.menuIsDisabled)
         {
            return;
         }
         if(PopUpControl.isModal() && m_lastKeyCode != param1)
         {
            return;
         }
         m_lastKeyCode = param1;
         var _loc2_:int = param1;
         if(KeyControl.gClosestNPC_Code !== _loc2_)
         {
         }
      }
      
      public function addOneQuickKey(param1:int, param2:Object) : void
      {
         var _loc3_:uint = 0;
         if(param2 is PropBaseData)
         {
            trace("增加物品快捷键");
         }
         _loc3_ = 1;
         while(_loc3_ < 5)
         {
            if(m_quickKeys.getValue(_loc3_) && m_quickKeys.getValue(_loc3_) is SkillData && param2 && param2 is SkillData && (m_quickKeys.getValue(_loc3_) as SkillData).id == (param2 as SkillData).id)
            {
               deleteOneQuickKey(_loc3_);
            }
            _loc3_++;
         }
         m_quickKeys.put(param1,param2);
         TransferControl.getInstance().dispatchUpdateKeyPanelEvent(param1);
      }
      
      public function deleteOneQuickKey(param1:int) : void
      {
         var _loc2_:Object = m_quickKeys.remove(param1);
         TransferControl.getInstance().dispatchUpdateKeyPanelEvent(param1);
      }
      
      public function clearAllQuickKey() : void
      {
         m_quickKeys.clear();
      }
      
      public function usePropByQuickKey(param1:int) : Boolean
      {
         switch(param1)
         {
            case KeyControl.gUse_1Code:
               return usePropsByGridID(5);
            case KeyControl.gUse_2Code:
               return usePropsByGridID(6);
            case KeyControl.gUse_3Code:
               return usePropsByGridID(7);
            case KeyControl.gUse_4Code:
               return usePropsByGridID(8);
            case KeyControl.gUse_5Code:
            case KeyControl.gUse_6Code:
               break;
            default:
               return false;
         }
         releasePersonalityAction(param1);
         return false;
      }
      
      private function releasePersonalityAction(param1:int) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = int(GameData.me.personalityAction);
         if(GameData.me.personalityAction > 0)
         {
            if(GameData.me.actID == 2 || GameData.me.actID == 1 || GameData.me.actID == 3 || GameData.me.actID == 33 || GameData.me.actID == 38 || GameData.me.actID == 50 || GameData.me.actID == 37 || GameData.me.actID == 34 || GameData.me.actID == 4 || GameData.me.actID == 32)
            {
               _loc2_ = SoulSkinModule.getInstance().getSpecialActIdDataById(GameData.me.personalityAction);
               if(_loc2_)
               {
                  GameData.me.actID = int(_loc2_["ActId"]);
                  MessageControl.getInstance().sendMeMoveCMD();
               }
            }
         }
      }
      
      private function usePropsByGridID(param1:int) : Boolean
      {
         var _loc3_:PropBaseData = null;
         if(staticCFG.GameArea == 1 || Boolean(staticCFG.isCommonArea()))
         {
            HintTextControl.getInstance().showMsgById(1401);
            return false;
         }
         var _loc2_:PropBaseData = m_quickKeys.getValue(param1) as PropBaseData;
         if(_loc2_)
         {
            _loc3_ = DataBackpackControl.getInstance().getPropDataBySubType(_loc2_.itemId);
            DataBackpackControl.getInstance().useProp(_loc3_);
            TransferControl.getInstance().dispatchUpdateKeyPanelEvent(param1);
            return true;
         }
         return false;
      }
      
      public function updatePropsCountInQuickKeys() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Object = null;
         var _loc4_:int = 0;
         var _loc3_:Array = this.m_quickKeys.keys();
         for each(_loc1_ in _loc3_)
         {
            _loc2_ = this.m_quickKeys.getValue(_loc1_);
            if(_loc2_ is PropBaseData)
            {
               _loc4_ = int(GameData.g_goodsList.getCountByItemId(PropBaseData(_loc2_).itemId));
               if(_loc4_ == 0)
               {
                  this.deleteOneQuickKey(_loc1_);
                  this.writeQuickKeyDeploy();
               }
               else if(PropBaseData(_loc2_).curHeapNum != _loc4_)
               {
                  PropBaseData(_loc2_).curHeapNum = _loc4_;
                  this.addOneQuickKey(_loc1_,_loc2_);
                  Global.g_LocalEvents.dispatchEvent(new LocalEvent("QUICKKEY_CHANGED"));
               }
            }
         }
      }
      
      public function addToKeyFromBackpack(param1:int, param2:int, param3:Boolean) : void
      {
         var _loc8_:Object = null;
         var _loc5_:int = param2;
         if(param3)
         {
            _loc5_ = BackpackControl.getInstance().getIndexByGridId(_loc5_);
         }
         if(_loc5_ < 0)
         {
            PromptControl.getInstance().autoDestroyText("无效的格子ID");
            return;
         }
         if(param1 < 5)
         {
            PromptControl.getInstance().autoDestroyText("不能将物品放入技能栏中");
            return;
         }
         var _loc4_:PropBaseData = DataBackpackControl.getInstance().getProp(_loc5_);
         if(_loc4_.ItemKind1 != 2 || IsForbiddenQuick(_loc4_.itemId) || _loc4_.ItemKind2 == 40)
         {
            PromptControl.getInstance().autoDestroyText("该物品不可放入到快捷栏中");
            TransferControl.getInstance().dispatchUpdateGamePropsEvent([param2]);
            return;
         }
         var _loc7_:PropBaseData = GameData.g_propList.getProp(_loc4_.itemId);
         _loc7_.curHeapNum = DataBackpackControl.getInstance().getCountBySubType(_loc4_.itemId);
         _loc7_.index = param1;
         if(_loc7_.curHeapNum == 0)
         {
            return;
         }
         var _loc6_:int = 1;
         while(_loc6_ <= 16)
         {
            _loc8_ = m_quickKeys.getValue(_loc6_);
            if(_loc8_)
            {
               if(_loc8_ is PropBaseData && PropBaseData(_loc8_).itemId == _loc4_.itemId)
               {
                  this.deleteOneQuickKey(_loc6_);
               }
            }
            _loc6_++;
         }
         this.addOneQuickKey(param1,_loc7_);
         TransferControl.getInstance().dispatchUpdateGamePropsEvent([param2]);
         this.writeQuickKeyDeploy();
      }
      
      public function addToKeyFromSkill(param1:int, param2:int) : void
      {
         if(param1 > 4)
         {
            PromptControl.getInstance().autoDestroyText("不能将技能放入物品栏中");
            return;
         }
         var _loc3_:SkillData = GameData.g_skillList.getSkill(param2);
         addOneQuickKey(param1,_loc3_);
         writeQuickKeyDeploy();
      }
      
      public function addToKeyFromKey(param1:int, param2:int) : void
      {
         if(param1 > 4 && param2 < 5)
         {
            PromptControl.getInstance().autoDestroyText("不能将技能放入物品栏中");
            return;
         }
         if(param2 > 4 && param1 < 5)
         {
            PromptControl.getInstance().autoDestroyText("不能将物品放入技能栏中");
            return;
         }
         var _loc3_:Object = this.m_quickKeys.getValue(param2);
         var _loc4_:Object = this.m_quickKeys.getValue(param1);
         this.addOneQuickKey(param1,_loc3_);
         this.addOneQuickKey(param2,_loc4_);
         this.writeQuickKeyDeploy();
      }
      
      public function writeQuickKeyDeploy(param1:Boolean = false) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:Object = null;
         var _loc2_:String = "85,73,79,76,80,186,188,190,49,50,51,52,53,54,55,56,87,83,65,68,74,75,67,72,66,77,86,89,81,78,32,84,90,0,88,71,373,375,27";
         _loc3_ = 1;
         for(; _loc3_ <= 10; _loc3_++)
         {
            _loc6_ = m_quickKeys.getValue(_loc3_);
            if(_loc6_)
            {
               if(_loc6_ is PropBaseData)
               {
                  _loc5_ = 1;
                  _loc4_ = int(PropBaseData(_loc6_).itemId);
                  if(_loc3_ <= 4 || _loc3_ >= 9)
                  {
                     continue;
                  }
               }
               if(_loc6_ is SkillData)
               {
                  _loc5_ = 2;
                  _loc4_ = int(SkillData(_loc6_).id);
                  if(_loc3_ > 4 && _loc3_ < 9)
                  {
                     continue;
                  }
               }
               _loc2_ = _loc2_ + "," + _loc5_ + "" + (_loc3_ + 10) + "" + _loc4_;
            }
         }
         if(!param1)
         {
            net.protocol.fight.Send.sendChangeSkillSettiongs(_loc2_);
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("QUICKKEY_CHANGED"));
      }
      
      public function readQuickKeyDeploy(param1:String) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc7_:String = null;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:Object = null;
         this.clearAllQuickKey();
         if(param1 == "")
         {
            resetToDefault();
         }
         else
         {
            _loc2_ = param1.match(/\d{1,}/g);
            GameSetMemoryData.s_skill1_keyCode = uint(_loc2_[0]);
            GameSetMemoryData.s_skill2_keyCode = uint(_loc2_[1]);
            GameSetMemoryData.s_skill3_keyCode = uint(_loc2_[2]);
            GameSetMemoryData.s_skill4_keyCode = uint(_loc2_[3]);
            GameSetMemoryData.s_skill5_keyCode = uint(_loc2_[4]);
            GameSetMemoryData.s_skill6_keyCode = uint(_loc2_[5]);
            GameSetMemoryData.s_skill7_keyCode = uint(_loc2_[6]);
            GameSetMemoryData.s_skill8_keyCode = uint(_loc2_[7]);
            GameSetMemoryData.s_prop1_keyCode = uint(_loc2_[8]);
            GameSetMemoryData.s_prop2_keyCode = uint(_loc2_[9]);
            GameSetMemoryData.s_prop3_keyCode = uint(_loc2_[10]);
            GameSetMemoryData.s_prop4_keyCode = uint(_loc2_[11]);
            GameSetMemoryData.s_prop5_keyCode = uint(_loc2_[12]);
            GameSetMemoryData.s_prop6_keyCode = uint(_loc2_[13]);
            GameSetMemoryData.s_prop7_keyCode = uint(_loc2_[14]);
            GameSetMemoryData.s_prop8_keyCode = uint(_loc2_[15]);
            GameSetMemoryData.s_up_keyCode = uint(_loc2_[16]);
            GameSetMemoryData.s_down_keyCode = uint(_loc2_[17]);
            GameSetMemoryData.s_left_keyCode = uint(_loc2_[18]);
            GameSetMemoryData.s_right_keyCode = uint(_loc2_[19]);
            GameSetMemoryData.s_attack_keyCode = uint(_loc2_[20]);
            GameSetMemoryData.s_jump_keyCode = uint(_loc2_[21]);
            GameSetMemoryData.s_role_keyCode = uint(_loc2_[22]);
            GameSetMemoryData.s_soul_keyCode = uint(_loc2_[23]);
            GameSetMemoryData.s_backpack_keyCode = uint(_loc2_[24]);
            GameSetMemoryData.s_map_keyCode = uint(_loc2_[25]);
            GameSetMemoryData.s_make_soul_keyCode = uint(_loc2_[26]);
            GameSetMemoryData.s_task_keyCode = uint(_loc2_[28]);
            GameSetMemoryData.s_social_keyCode = uint(_loc2_[29]);
            GameSetMemoryData.s_closestNPC_keyCode = uint(_loc2_[30]);
            GameSetMemoryData.s_pet_keyCode = uint(_loc2_[31]);
            GameSetMemoryData.s_skill_keyCode = uint(_loc2_[32]);
            GameSetMemoryData.s_produce_keyCode = uint(_loc2_[33]);
            GameSetMemoryData.s_guild_keyCode = uint(_loc2_[34]);
            GameSetMemoryData.s_propShop_keyCode = uint(_loc2_[35]);
            GameSetMemoryData.s_sysSet_keyCode = uint(_loc2_[38]);
            _loc3_ = 39;
            while(_loc3_ < _loc2_.length)
            {
               _loc7_ = _loc2_[_loc3_];
               _loc6_ = int(_loc7_.slice(0,1));
               _loc4_ = int(_loc7_.slice(1,3)) - 10;
               if(_loc4_ <= 0)
               {
                  _loc3_++;
               }
               else
               {
                  _loc5_ = int(_loc7_.slice(3));
                  if(_loc6_ == 1)
                  {
                     _loc8_ = GameData.g_propList.getProp(_loc5_);
                     _loc8_.curHeapNum = DataBackpackControl.getInstance().getCountBySubType((_loc8_ as PropBaseData).itemId);
                     _loc8_.index = _loc4_;
                     if(_loc8_.curHeapNum != 0)
                     {
                        addOneQuickKey(_loc4_,_loc8_);
                     }
                  }
                  else if(_loc6_ == 2)
                  {
                     if(_loc5_ % 10 != 0)
                     {
                        _loc8_ = GameData.g_skillList.getSkill(_loc5_);
                        trace("玩家技能快捷键,gridId：",_loc4_," id:",_loc5_," valueData:",_loc8_);
                        addOneQuickKey(_loc4_,_loc8_);
                     }
                  }
                  _loc3_++;
               }
            }
         }
         KeyControl.setKey();
         writeQuickKeyDeploy(true);
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("QUICKKEY_CHANGED"));
      }
      
      private function resetToDefault() : void
      {
         GameSetMemoryData.s_skill1_keyCode = 85;
         GameSetMemoryData.s_skill2_keyCode = 73;
         GameSetMemoryData.s_skill3_keyCode = 79;
         GameSetMemoryData.s_skill4_keyCode = 76;
         GameSetMemoryData.s_skill5_keyCode = 72;
         GameSetMemoryData.s_skill6_keyCode = 186;
         GameSetMemoryData.s_skill7_keyCode = 188;
         GameSetMemoryData.s_skill8_keyCode = 190;
         GameSetMemoryData.s_prop1_keyCode = 49;
         GameSetMemoryData.s_prop2_keyCode = 50;
         GameSetMemoryData.s_prop3_keyCode = 51;
         GameSetMemoryData.s_prop4_keyCode = 52;
         GameSetMemoryData.s_prop5_keyCode = 53;
         GameSetMemoryData.s_prop6_keyCode = 54;
         GameSetMemoryData.s_prop7_keyCode = 55;
         GameSetMemoryData.s_prop8_keyCode = 56;
         GameSetMemoryData.s_up_keyCode = 87;
         GameSetMemoryData.s_down_keyCode = 83;
         GameSetMemoryData.s_left_keyCode = 65;
         GameSetMemoryData.s_right_keyCode = 68;
         GameSetMemoryData.s_attack_keyCode = 74;
         GameSetMemoryData.s_jump_keyCode = 75;
         GameSetMemoryData.s_role_keyCode = 67;
         GameSetMemoryData.s_soul_keyCode = 72;
         GameSetMemoryData.s_backpack_keyCode = 66;
         GameSetMemoryData.s_map_keyCode = 77;
         GameSetMemoryData.s_forge_keyCode = 86;
         GameSetMemoryData.s_task_keyCode = 81;
         GameSetMemoryData.s_social_keyCode = 78;
         GameSetMemoryData.s_closestNPC_keyCode = 32;
         GameSetMemoryData.s_pet_keyCode = 84;
         GameSetMemoryData.s_skill_keyCode = 90;
         GameSetMemoryData.s_guild_keyCode = 88;
         GameSetMemoryData.s_propShop_keyCode = 71;
         GameSetMemoryData.s_sysSet_keyCode = 27;
         GameSetMemoryData.s_gphone_keyCode = 0;
         GameSetMemoryData.s_gVip_keyCode = 71;
         GameSetMemoryData.s_make_soul_keyCode = 86;
         GameSetMemoryData.s_quickyOpenTrainCode = 75;
      }
      
      public function setSkillQuick(param1:int, param2:int) : void
      {
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:SoulSlotData = SoulModel.getInstance().getSoul(param1);
         var _loc6_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(_loc3_.itemId);
         if(_loc6_.soulType == 1)
         {
            return;
         }
         var _loc7_:Array = _loc3_.ball.soulBallActiveSkill;
         var _loc4_:Array = _loc3_.ball.soulBallSkillArr;
         _loc5_ = 0;
         while(_loc5_ < _loc7_.length)
         {
            if(_loc7_[_loc5_] == param2)
            {
               break;
            }
            _loc5_++;
         }
         _loc8_ = 2;
         while(_loc8_ < _loc4_.length)
         {
            if(param2 - _loc4_[_loc8_] <= 10 && param2 - _loc4_[_loc8_] > 0)
            {
               net.protocol.soul.Send.sendSkillQuick(param1,_loc5_ + 11,_loc8_ - 1);
               return;
            }
            _loc8_++;
         }
         _loc8_ = 2;
         while(_loc8_ < _loc4_.length)
         {
            if(_loc4_[_loc8_] == 0)
            {
               net.protocol.soul.Send.sendSkillQuick(param1,_loc5_ + 11,_loc8_ - 1);
               return;
            }
            _loc8_++;
         }
         if(_loc8_ < 4)
         {
            net.protocol.soul.Send.sendSkillQuick(param1,_loc5_ + 11,_loc8_ - 1);
         }
      }
   }
}

