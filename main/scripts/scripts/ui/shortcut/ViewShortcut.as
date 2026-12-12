package ui.shortcut
{
   import Loading.LoadingConf;
   import animation.ITween;
   import cfg.Global;
   import cfg.GlobalResource_ITEM;
   import cfg.staticCFG;
   import control.CheckHallControl;
   import control.KeyControl;
   import control.QuickKeyControl;
   import control.TweenControl;
   import control.buff.IBuff;
   import control.buff.IBuffContainer;
   import control.compete.CompeteChannelData;
   import control.compete.CompeteChannelDataControl;
   import control.data.DataSkillControl;
   import control.mouse.IMIMoveAccept;
   import control.mouse.IMIMoveable;
   import control.mouse.IMInteractive;
   import control.mouse.MouseControl;
   import control.mouse.icon.AbsIconMove;
   import control.player.me.SkillMeActControl;
   import control.room.RoomControl;
   import control.skill.SkillActControl;
   import data.AbsIconData;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.skill.SkillData;
   import data.skill.SkillLearnData;
   import data.skill.SkillList;
   import data.soul.SoulLevelXmlData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import func.newOrbment.NewOrbmentControl;
   import ui.backpack.PanelBackpack;
   import ui.base.UIFactory;
   import ui.newSoulSkill.SoulSkillControl;
   import ui.profile.RoleInfoManager;
   import ui.prompt.PromptControl;
   import ui.setting.value.GameSetMemoryData;
   import ui.shortcut.grid.GridShortCut;
   import uiComponent.ProgressBar.F_progressBar;
   import uiComponent.grid.F_GridQuick;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.BattleUtils;
   import utils.ColorTool;
   import utils.ConnectLog;
   import utils.DateManage;
   
   public class ViewShortcut extends Sprite implements ITween, IMIMoveAccept
   {
      
      private static const MOUSE_DOWN:int = 1;
      
      private static const MOUSE_DRAG:int = 0;
      
      private var m_mainView:MovieClip;
      
      private var m_expBar:MovieClip;
      
      private var m_expTip:F_itemTip;
      
      private var m_vitBar:MovieClip;
      
      private var m_vitTip:F_itemTip;
      
      private var m_gridList:Vector.<F_GridQuick>;
      
      private var m_isCoolDown:Boolean;
      
      private var m_mouseState:int;
      
      private var m_fSkillGrid:F_GridQuick;
      
      private var m_mcTempSkill:MovieClip;
      
      private var m_mcSpaceSkill:MovieClip;
      
      private var m_spaceSkillGrid:F_GridQuick;
      
      private var m_forceCoolDown:Boolean;
      
      private var m_isLock:Boolean;
      
      private var m_curExp:int = 0;
      
      private var m_curVit:int = 0;
      
      private var m_last_active:int = 0;
      
      private var _totalTime:int;
      
      private var m_mcSPSkill:MovieClip;
      
      private var m_mcSpMark:MovieClip;
      
      private var m_progressSP:F_progressBar;
      
      private var m_dealTime:int;
      
      private var m_txtCoolTime:F_label;
      
      private var m_spSkillData:SkillData;
      
      private var m_mcAMP:MovieClip;
      
      private var m_mcMaxAMP:MovieClip;
      
      private var m_mcMark:MovieClip;
      
      private var m_progressAMP:F_progressBar;
      
      private var m_mcCombo:MovieClip;
      
      private var m_comboSkill:F_absGrid;
      
      private var m_comboEffect:MovieClip;
      
      private var m_flagEffect:MovieClip;
      
      private var m_flagEffectLong:MovieClip;
      
      private var m_soulXmlData:SoulSlotXmlData;
      
      public function ViewShortcut()
      {
         super();
         iniUI();
         addEventListener("click",this.onClickHandler);
         addEventListener("mouseUp",this.onMouseUpHandler);
         addEventListener("mouseDown",this.onMouseDownHandeler);
         Global.g_LocalEvents.addEventListener("updateKeyPanelGrid",this.updateKeyPanelGrid);
         Global.g_LocalEvents.addEventListener("QUICKKEY_CHANGED",updateAllGrid);
         Global.g_LocalEvents.addEventListener("VIT_CHANGE",onVitChange);
         Global.g_LocalEvents.addEventListener("CHANGE_AMP",onAMPChange);
         Global.g_LocalEvents.addEventListener("CHANGE_SPV",onANPChange);
         Global.g_LocalEvents.addEventListener("BUFF_CHANGE_SKILL",onBuffChangeSkill);
      }
      
      private function iniUI() : void
      {
         var _loc2_:String = null;
         var _loc3_:F_GridQuick = null;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_ShortCutView") as MovieClip;
         var _loc1_:int = 1;
         m_gridList = new Vector.<F_GridQuick>();
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            _loc2_ = "fla_mcSkillSlot" + _loc1_.toString();
            _loc3_ = new GridShortCut(_loc1_,m_mainView[_loc2_]);
            if(LoadingConf.g_isMobile)
            {
               _loc3_.funClcik = onTouchGrid;
            }
            m_gridList.push(_loc3_);
            _loc1_++;
         }
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            _loc2_ = "fla_mcItemSlot" + _loc1_.toString();
            _loc3_ = new F_GridQuick(_loc1_ + 4,m_mainView[_loc2_]);
            if(LoadingConf.g_isMobile)
            {
               _loc3_.funClcik = onTouchGrid;
            }
            m_gridList.push(_loc3_);
            _loc1_++;
         }
         _loc1_ = 1;
         while(_loc1_ <= 1)
         {
            _loc2_ = "fla_mcSkillSlot5";
            _loc3_ = new GridShortCut(10,m_mainView[_loc2_]);
            if(LoadingConf.g_isMobile)
            {
               _loc3_.funClcik = onTouchGrid;
            }
            m_gridList.push(_loc3_);
            m_gridList[9] = _loc3_;
            _loc1_++;
         }
         m_mcTempSkill = m_mainView["fla_mcFGridSkill"];
         m_fSkillGrid = new GridShortCut(12,m_mcTempSkill["fla_mcSkillSlotF"]);
         m_fSkillGrid.funClcik = onTouchGrid;
         m_mcTempSkill.visible = false;
         m_mcSpaceSkill = m_mainView["fla_mcSpaceGridSkill"];
         m_spaceSkillGrid = new GridShortCut(13,m_mcSpaceSkill["fla_mcSkillSlotF"]);
         m_spaceSkillGrid.funClcik = onTouchGrid;
         m_mcSpaceSkill.visible = false;
         m_expBar = m_mainView["fla_mcExpBar"];
         m_expBar.gotoAndStop(1);
         m_expTip = new F_itemTip(m_expBar);
         m_vitBar = m_mainView["fla_mcVitBar"];
         m_vitBar.gotoAndStop(1);
         m_vitTip = new F_itemTip(m_vitBar);
         onInitAMP();
         onInitSpSkill();
         onInitComboSkill();
         addChild(m_mainView);
         updateExp();
         onVitChange();
         updateAllGrid();
         onAMPChange();
         onANPChange();
      }
      
      private function onTouchGrid(param1:int, param2:int) : void
      {
         trace("_gridIndex = " + param1);
         ConnectLog.getInstance().writeLog("_gridIndex = " + param1);
         doAction(this.getKeyCodeByGridID(param1));
      }
      
      private function updateKeyPanelGrid(param1:LocalEvent) : void
      {
         var _loc2_:int = int(param1.Parameter);
         var _loc3_:AbsIconData = QuickKeyControl.getInstance().quickKeys.getValue(_loc2_) as AbsIconData;
         updateOneKeyboard(_loc3_,_loc2_);
         update(_loc3_,_loc2_);
         showBeastSkillGrid();
      }
      
      private function updateAllGrid(param1:LocalEvent = null) : void
      {
         var _loc3_:AbsIconData = null;
         var _loc5_:String = null;
         var _loc4_:int = 0;
         var _loc2_:Dictionary = QuickKeyControl.getInstance().quickKeys.content;
         m_forceCoolDown = true;
         _loc4_ = 1;
         while(_loc4_ <= 4)
         {
            update(null,_loc4_);
            _loc4_++;
         }
         updateKeyboard(9,0);
         for(_loc5_ in _loc2_)
         {
            _loc3_ = _loc2_[_loc5_];
            updateOneKeyboard(_loc3_,int(_loc5_));
            update(_loc3_,int(_loc5_));
         }
         this.showBeastSkillGrid();
         onAMPChange();
         onANPChange();
      }
      
      private function updateOneKeyboard(param1:AbsIconData, param2:int) : void
      {
         if(param1 is SkillData)
         {
            updateKeyboard(param2,SkillData(param1).group);
         }
         else
         {
            updateKeyboard(param2,0);
         }
      }
      
      private function update(param1:AbsIconData, param2:int) : void
      {
         if(param2 == 9)
         {
            return;
         }
         if(param2 != 10)
         {
            if(param2 < 1 || param2 > m_gridList.length)
            {
               return;
            }
         }
         var _loc3_:F_GridQuick = m_gridList[param2 - 1];
         if(!_loc3_)
         {
            return;
         }
         if(param1)
         {
            param1.father = 1;
            param1.move = true;
            _loc3_.showComboEffect();
            _loc3_.addOrUpdateIcon(param1,1,true);
            if(param1 is SkillData)
            {
               _loc3_.getGridIcon().textVisible = false;
               if(NewOrbmentControl.getInstance().getIfAwakeSkillById(param1.id))
               {
                  param1.quality = 4;
               }
            }
            else
            {
               _loc3_.getGridIcon().textVisible = true;
            }
            param1.father = 1;
            param1.move = true;
            return;
         }
         updateKeyboard(_loc3_.gridID,0);
         _loc3_.addOrUpdateIcon(param1,1,false);
      }
      
      private function onBuffChangeSkill(param1:LocalEvent) : void
      {
         var _loc6_:F_GridQuick = null;
         var _loc3_:AbsIconData = null;
         var _loc2_:SkillData = null;
         var _loc4_:SkillData = null;
         var _loc5_:Object = param1.Parameter;
         for each(_loc6_ in m_gridList)
         {
            _loc3_ = _loc6_.getGridIcon().absIconData;
            if(_loc3_ && _loc3_ is SkillData)
            {
               _loc4_ = GameData.g_skillList.getSkill(SkillData(_loc3_).id);
               if(_loc4_.buffChangeSkill && _loc4_.buffChangeSkill.length >= 3)
               {
                  if(_loc5_.buffId == _loc4_.buffChangeSkill[0] && _loc5_.flag == _loc4_.buffChangeSkill[1])
                  {
                     _loc2_ = GameData.g_skillList.getSkill(_loc4_.buffChangeSkill[2]);
                     _loc6_.addOrUpdateIcon(_loc2_,1,true);
                     break;
                  }
               }
            }
         }
      }
      
      public function accept(param1:IMIMoveable) : void
      {
         if(m_isLock)
         {
            return;
         }
         if(param1.parentMoveAccept is PanelBackpack)
         {
            QuickKeyControl.getInstance().addToKeyFromBackpack(param1.toIndex,param1.orgIndex,true);
         }
         else if(param1.parentMoveAccept is ViewShortcut)
         {
            QuickKeyControl.getInstance().addToKeyFromKey(param1.toIndex,param1.orgIndex);
         }
      }
      
      public function updateExp() : void
      {
         var _loc1_:SoulLevelXmlData = null;
         var _loc3_:SoulSlotData = SoulModel.getInstance().getSoul(GameData.me.slotID);
         if(!_loc3_)
         {
            return;
         }
         var _loc4_:int = int(_loc3_.ball.soulBallLv);
         if(_loc4_ == 100)
         {
            _loc1_ = SoulModel.getInstance().getLevelKeyBox().getValue(100);
         }
         else
         {
            _loc1_ = SoulModel.getInstance().getLevelKeyBox().getValue(_loc3_.ball.soulBallLv + 1);
         }
         var _loc5_:int = int(SoulModel.getInstance().travelerExp(_loc3_.ball,_loc1_.exp));
         if(_loc3_.ball.soulRebirth > 0)
         {
            _loc5_ = int(SoulModel.getInstance().travelerExp(_loc3_.ball,_loc1_.rebirthExp));
         }
         var _loc6_:int = int(_loc3_.ball.soulBallExp);
         var _loc2_:int = _loc6_ * 100 / _loc5_;
         if(_loc2_ != m_curExp)
         {
            m_curExp = _loc2_;
            m_expBar.gotoAndStop(m_curExp);
         }
         if(_loc3_.ball.soulBallLv < 100)
         {
            m_expTip.tipContent = "经验值：" + _loc6_ + "/" + _loc5_;
         }
         else
         {
            m_expTip.tipContent = "满级";
         }
      }
      
      public function onVitChange(param1:LocalEvent = null) : void
      {
         var _loc2_:int = GameData.me.nowVit * 100 / GameData.me.maxVit;
         if(_loc2_ != this.m_curVit)
         {
            this.m_curVit = _loc2_;
            m_vitBar.gotoAndStop(m_curVit);
         }
         m_vitTip.tipContent = "活力值：" + GameData.me.nowVit + "/" + GameData.me.maxVit;
      }
      
      public function getFirstEmptyGrid() : F_GridQuick
      {
         var _loc1_:F_GridQuick = null;
         for each(_loc1_ in m_gridList)
         {
            if(!_loc1_.isOccupied())
            {
               return _loc1_;
            }
         }
         return null;
      }
      
      public function getFirstEmptyItemGrid() : F_GridQuick
      {
         var _loc1_:F_GridQuick = null;
         for each(_loc1_ in m_gridList)
         {
            if(!_loc1_.isOccupied() && _loc1_.gridID >= 5)
            {
               return _loc1_;
            }
         }
         return null;
      }
      
      public function lockTheKeyBar() : void
      {
         m_isLock = true;
      }
      
      public function unLockTheKeyBar() : void
      {
         m_isLock = false;
      }
      
      public function updateSkillKeyIcon() : void
      {
         var _loc5_:int = 0;
         var _loc6_:SkillData = null;
         var _loc3_:Boolean = false;
         var _loc8_:SkillData = null;
         var _loc2_:Array = GameData.g_skillList.getValues();
         var _loc7_:Array = QuickKeyControl.getInstance().quickKeys.keys();
         var _loc1_:Boolean = true;
         var _loc4_:int = 0;
         while(_loc4_ < _loc7_.length)
         {
            _loc5_ = int(_loc7_[_loc4_]);
            _loc6_ = QuickKeyControl.getInstance().quickKeys.getValue(_loc5_) as SkillData;
            if(_loc6_)
            {
               _loc3_ = false;
               for each(_loc8_ in _loc2_)
               {
                  if(_loc8_.id == _loc6_.id && Boolean(_loc8_.visible))
                  {
                     QuickKeyControl.getInstance().addOneQuickKey(_loc5_,_loc8_);
                     _loc3_ = true;
                     _loc1_ = false;
                     break;
                  }
               }
               if(!_loc3_)
               {
                  QuickKeyControl.getInstance().deleteOneQuickKey(_loc5_);
                  _loc1_ = false;
               }
            }
            _loc4_++;
         }
         QuickKeyControl.getInstance().writeQuickKeyDeploy(_loc1_);
      }
      
      public function updateGridText() : void
      {
         this.m_gridList[0].setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_skill1_keyCode));
         this.m_gridList[1].setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_skill2_keyCode));
         this.m_gridList[2].setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_skill3_keyCode));
         this.m_gridList[3].setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_skill4_keyCode));
         this.m_gridList[4].setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_prop1_keyCode));
         this.m_gridList[5].setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_prop2_keyCode));
         this.m_gridList[6].setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_prop3_keyCode));
         this.m_gridList[7].setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_prop4_keyCode));
         this.m_gridList[9].setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_skill6_keyCode));
         this.m_fSkillGrid.setGridText("F");
         this.m_spaceSkillGrid.setGridText("SPC");
         onAMPChange();
         onANPChange();
      }
      
      public function showBeastSkillGrid() : void
      {
         var _loc6_:Boolean = false;
         var _loc2_:int = 0;
         var _loc1_:CompeteChannelData = null;
         var _loc4_:SoulSlotData = null;
         var _loc5_:int = 10;
         var _loc3_:F_GridQuick = m_gridList[_loc5_ - 1];
         if(_loc3_)
         {
            _loc6_ = false;
            _loc2_ = RoomControl.getInstance().stateData.roomType;
            _loc1_ = CompeteChannelDataControl.getInstance().getChannelData(_loc2_);
            if(_loc1_)
            {
               _loc6_ = staticCFG.isPking() && _loc1_.useBeastSkill;
            }
            if(_loc2_ == 820001 && RoomControl.getInstance().isInRoom)
            {
               _loc6_ = true;
            }
            if(RoomControl.getInstance().checkInPKWheelBeastMode())
            {
               _loc6_ = true;
            }
            _loc4_ = SoulModel.getInstance().getSoul(GameData.me.slotID);
            if(_loc4_)
            {
               _loc6_ &&= _loc4_.ball.beastId > 0;
            }
            _loc3_.visible = _loc6_;
            if(_loc6_)
            {
               if(_loc3_.getGridIcon())
               {
                  updateKeyboard(_loc5_,SkillData(_loc3_.getGridIcon().absIconData).group);
               }
               else
               {
                  updateKeyboard(_loc5_,0);
               }
            }
            else
            {
               updateKeyboard(_loc5_,0);
            }
         }
      }
      
      private function updateKeyboard(param1:int, param2:int) : void
      {
         if(param1 == F_GridQuick(m_gridList[0]).gridID)
         {
            KeyControl.gAttack_1Box = param2;
         }
         else if(param1 == F_GridQuick(m_gridList[1]).gridID)
         {
            KeyControl.gAttack_2Box = param2;
         }
         else if(param1 == F_GridQuick(m_gridList[2]).gridID)
         {
            KeyControl.gAttack_3Box = param2;
         }
         else if(param1 == F_GridQuick(m_gridList[3]).gridID)
         {
            KeyControl.gAttack_4Box = param2;
         }
         else if(param1 == F_GridQuick(m_gridList[4]).gridID)
         {
            KeyControl.gAttack_5Box = param2;
         }
         else if(param1 == F_GridQuick(m_gridList[5]).gridID)
         {
            KeyControl.gAttack_6Box = param2;
         }
         else if(param1 == F_GridQuick(m_gridList[6]).gridID)
         {
            KeyControl.gAttack_7Box = param2;
         }
         else if(param1 == F_GridQuick(m_gridList[7]).gridID)
         {
            KeyControl.gAttack_8Box = param2;
         }
         else if(param1 == 9)
         {
            KeyControl.gAttack_11Box = param2;
         }
         else if(param1 == F_GridQuick(m_gridList[9]).gridID)
         {
            KeyControl.gAttack_12Box = param2;
         }
      }
      
      private function getKeyCodeByGridID(param1:int) : uint
      {
         switch(param1 - 1)
         {
            case 0:
               return GameSetMemoryData.s_skill1_keyCode;
            case 1:
               return GameSetMemoryData.s_skill2_keyCode;
            case 2:
               return GameSetMemoryData.s_skill3_keyCode;
            case 3:
               return GameSetMemoryData.s_skill4_keyCode;
            case 4:
               return GameSetMemoryData.s_prop1_keyCode;
            case 5:
               return GameSetMemoryData.s_prop2_keyCode;
            case 6:
               return GameSetMemoryData.s_prop3_keyCode;
            case 7:
               return GameSetMemoryData.s_prop4_keyCode;
            case 8:
               return GameSetMemoryData.s_skill5_keyCode;
            case 9:
               return GameSetMemoryData.s_prop6_keyCode;
            case 10:
               return GameSetMemoryData.s_skill6_keyCode;
            case 11:
               return 70;
            case 12:
               return 32;
            default:
               return 0;
         }
      }
      
      private function GameSceneTypeChange() : void
      {
         Global.g_NetEvents.addEventListener("GAME_SCENETYPE_SUCCESS_CHANGE",GameSceneTypeChangeSuccess);
      }
      
      private function GameSceneTypeChangeSuccess(param1:GameEvent) : void
      {
      }
      
      private function myAllBuff() : Array
      {
         var _loc2_:Dictionary = null;
         var _loc4_:IBuff = null;
         var _loc3_:Array = [];
         var _loc1_:IBuffContainer = GameData.me.buffContainer;
         if(_loc1_)
         {
            _loc2_ = _loc1_.getAllBuff();
         }
         if(_loc2_)
         {
            for each(_loc4_ in _loc2_)
            {
               if(_loc4_ && _loc4_.data)
               {
                  _loc3_.push(_loc4_.data.id);
               }
            }
         }
         return _loc3_;
      }
      
      private function getSkillBuffCheck(param1:SkillLearnData) : SkillData
      {
         var _loc8_:Array = null;
         var _loc3_:SkillData = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:Boolean = false;
         _loc6_ = 0;
         var _loc7_:SkillList = GameData.g_skillList;
         if(param1)
         {
            _loc8_ = this.myAllBuff();
            for each(var _loc2_:int in param1.skills)
            {
               _loc3_ = _loc7_.getSkill(_loc2_);
               if(_loc3_ && _loc3_.buffCheck && _loc3_.buffCheck.length > 0)
               {
                  _loc5_ = int(_loc3_.buffCheck.length);
                  _loc4_ = int(_loc3_.buffCheck[_loc5_ - 1]);
                  if(_loc4_ == 1)
                  {
                     _loc6_ = 0;
                     while(_loc6_ < _loc5_ - 1)
                     {
                        if(_loc8_.indexOf(_loc3_.buffCheck[_loc6_]) >= 0)
                        {
                           return _loc3_;
                        }
                        _loc6_++;
                     }
                  }
                  else if(_loc4_ == 0)
                  {
                     _loc9_ = true;
                     _loc6_ = 0;
                     while(_loc6_ < _loc5_ - 1)
                     {
                        if(_loc8_.indexOf(_loc3_.buffCheck[_loc6_]) >= 0)
                        {
                           _loc9_ = false;
                        }
                        _loc6_++;
                     }
                     if(_loc9_)
                     {
                        return _loc3_;
                     }
                  }
               }
            }
         }
         return null;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc10_:F_GridQuick = null;
         var _loc3_:AbsIconData = null;
         var _loc2_:SkillData = null;
         var _loc4_:SkillData = null;
         var _loc7_:Array = null;
         var _loc8_:Boolean = false;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:PropBaseData = null;
         for each(_loc10_ in m_gridList)
         {
            m_isCoolDown = false;
            _loc2_ = null;
            if(_loc10_.isOccupied())
            {
               _loc3_ = _loc10_.getGridIcon().absIconData;
               if(_loc3_ is SkillData)
               {
                  _loc4_ = GameData.g_skillList.getSkill(SkillData(_loc3_).id);
                  if(!_loc4_)
                  {
                     _loc10_.addOrUpdateIcon(null);
                  }
                  else
                  {
                     this.updateCopySkillIcon(_loc10_,_loc3_ as SkillData);
                     if(_loc4_.onlyUseInNormal)
                     {
                        if(GameData.me.buffSoulId > 0)
                        {
                           _loc2_ = DataSkillControl.getShapeChangedSkillOfLearn(_loc4_.learnItem,1);
                           if(_loc2_)
                           {
                              _loc10_.addOrUpdateIcon(_loc2_);
                              _loc3_ = _loc10_.getGridIcon().absIconData;
                              _loc4_ = _loc2_;
                              _loc2_ = null;
                           }
                        }
                     }
                     else if(_loc4_.onlyUseInShapeChanged)
                     {
                        if(GameData.me.buffSoulId == 0)
                        {
                           _loc2_ = DataSkillControl.getNormalSkillOfLearn(_loc4_.learnItem,1);
                           if(_loc2_)
                           {
                              _loc10_.addOrUpdateIcon(_loc2_);
                              _loc3_ = _loc10_.getGridIcon().absIconData;
                              _loc4_ = _loc2_;
                              _loc2_ = null;
                           }
                        }
                     }
                     if(GameData.me.soulID == 10308 || GameData.me.soulID == 10213 || GameData.me.soulID == 10311 || GameData.me.soulID == 10312 || Boolean(_loc4_.buffCheckCd))
                     {
                        if(_loc4_.buffCheck && _loc4_.buffCheck.length > 0)
                        {
                           _loc2_ = this.getSkillBuffCheck(_loc4_.learnItem);
                           if(_loc2_)
                           {
                              _loc10_.addOrUpdateIcon(_loc2_);
                              _loc3_ = _loc10_.getGridIcon().absIconData;
                              _loc4_ = _loc2_;
                              _loc2_ = null;
                           }
                        }
                     }
                     if(int(SkillData(_loc3_).coolTime) > 0)
                     {
                        _loc2_ = SkillData(_loc3_);
                     }
                     if(_loc2_)
                     {
                        if(_loc2_.lockTime && _loc2_.lockTime.length > 0)
                        {
                           if(_loc2_.completeTime > 0 || _loc2_.id == 26600104)
                           {
                              if(this.checkShowComboEffect(_loc2_))
                              {
                                 _loc10_.getGridIcon().iconCooldown();
                                 _loc10_.showComboEffect();
                              }
                              else
                              {
                                 _loc10_.showComboEffect(true);
                                 _loc10_.getGridIcon().iconActivate();
                              }
                           }
                           else
                           {
                              _loc10_.getGridIcon().iconCooldown();
                           }
                           if(_loc2_.comboEndShowCD)
                           {
                              _loc10_.getGridIcon().iconCooldown();
                              _loc10_.showComboEffect();
                           }
                        }
                        else if(_loc2_.nextSkillCtrlTime > 0)
                        {
                           if(_loc4_.nextSkillCtrlBuffSelf && _loc4_.nextSkillCtrlBuffSelf.length > 0)
                           {
                              _loc7_ = this.myAllBuff();
                              _loc8_ = false;
                              _loc5_ = int(_loc4_.nextSkillCtrlBuffSelf.length);
                              _loc6_ = 0;
                              while(_loc6_ <= _loc5_ - 1)
                              {
                                 if(_loc7_.indexOf(int(_loc4_.nextSkillCtrlBuffSelf[_loc6_])) >= 0)
                                 {
                                    _loc8_ = true;
                                    break;
                                 }
                                 _loc6_++;
                              }
                              if(!_loc8_)
                              {
                                 _loc10_.getGridIcon().iconCooldown();
                                 _loc10_.showComboEffect();
                              }
                              else
                              {
                                 _loc10_.showComboEffect(true);
                                 _loc10_.getGridIcon().iconActivate();
                              }
                           }
                           else if(_loc4_.lockTimeNew <= 0)
                           {
                              _loc10_.getGridIcon().iconCooldown();
                              _loc10_.showComboEffect();
                           }
                           else
                           {
                              _loc4_.lockTimeNew -= param1;
                              _loc10_.showComboEffect(true);
                              _loc10_.getGridIcon().iconActivate();
                           }
                        }
                        else
                        {
                           _loc10_.getGridIcon().iconCooldown();
                        }
                        m_isCoolDown = true;
                        continue;
                     }
                  }
               }
               else if(_loc3_ is PropBaseData)
               {
                  _loc9_ = PropBaseData(_loc3_);
                  if(int(GameData.g_propCool.getValue(_loc9_.itemId)) > 0 || int(GameData.g_propCool.getValue("type" + _loc9_.coolType)) > 0)
                  {
                     _loc10_.getGridIcon().iconCooldown();
                     m_isCoolDown = true;
                     continue;
                  }
               }
               if(_loc10_.getGridIcon())
               {
                  if(!m_isCoolDown && Boolean(_loc10_.getGridIcon().isCooldown()))
                  {
                     _loc10_.getGridIcon().iconActivate();
                  }
               }
            }
         }
         restoreSPV(param1);
         refreshComboSkillCD();
         refreshTempSkillCD();
         refreshSpaceSkillCD();
         autoSendWarReport(param1);
         m_forceCoolDown = false;
      }
      
      private function checkShowComboEffect(param1:SkillData) : Boolean
      {
         var _loc2_:SkillData = null;
         if(DateManage.getInstance().getTime().time - (param1.completeTime + int(param1.lockTime[SkillActControl.getInstance().comboSkillIndex - 1])) > 0)
         {
            if(param1.id == 26600104)
            {
               _loc2_ = GameData.g_skillList.getSkill(266001042);
               if(_loc2_)
               {
                  if(_loc2_.completeTime > 0)
                  {
                     if(DateManage.getInstance().getTime().time - (_loc2_.completeTime + int(_loc2_.lockTime[0]) - 2000) > 0)
                     {
                        return true;
                     }
                     SkillMeActControl.getInstance().tempSkillIdCombo = _loc2_.id;
                     return false;
                  }
               }
            }
            SkillMeActControl.getInstance().tempSkillIdCombo = 0;
            return true;
         }
         SkillMeActControl.getInstance().tempSkillIdCombo = param1.id;
         return false;
      }
      
      private function autoSendWarReport(param1:int) : void
      {
         _totalTime += param1;
         if(_totalTime >= 10000)
         {
            autoSend();
         }
      }
      
      public function autoSend() : void
      {
         _totalTime = 0;
         BattleUtils.sendMoveContent();
         BattleUtils.sendWarContent();
      }
      
      private function updateCopySkillIcon(param1:F_GridQuick, param2:SkillData) : void
      {
         if(param2.type != 9)
         {
            return;
         }
         var _loc3_:Array = SkillMeActControl.getInstance().getSkillArrByKeyCode(KeyControl.last_active_skill_key,false);
         if(_loc3_)
         {
            if(m_last_active != KeyControl.last_active_skill_key)
            {
               param1.Icon.iconCooldown();
               m_last_active = KeyControl.last_active_skill_key;
            }
            param2.icon = GameData.g_skillList.getSkill(_loc3_[0]).myIcon;
         }
         else
         {
            param2.icon = param2.myIcon;
         }
         param1.addOrUpdateIcon(param2);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
         TweenControl.getInstance().removeTween(this);
         Global.g_LocalEvents.removeEventListener("updateKeyPanelGrid",this.updateKeyPanelGrid);
      }
      
      public function set enabled(param1:Boolean) : void
      {
      }
      
      public function get enabled() : Boolean
      {
         return true;
      }
      
      public function onPickUp(param1:IMIMoveable) : void
      {
      }
      
      public function onThrowAway(param1:IMIMoveable) : void
      {
         QuickKeyControl.getInstance().deleteOneQuickKey(param1.orgIndex);
         QuickKeyControl.getInstance().writeQuickKeyDeploy();
      }
      
      public function onDoubleAccept(param1:IMIMoveable) : void
      {
      }
      
      public function onPickUpFinish(param1:IMIMoveable) : void
      {
      }
      
      public function onMouseDownHandeler(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         addEventListener("mouseMove",this.onMouseMoveHandler);
         m_mouseState = 1;
      }
      
      private function onMouseUpHandler(param1:MouseEvent) : void
      {
         var _loc2_:GlobalResource_ITEM = null;
         param1.stopPropagation();
         removeEventListener("mouseMove",this.onMouseMoveHandler);
         if(param1.target is GlobalResource_ITEM)
         {
            _loc2_ = param1.target as GlobalResource_ITEM;
            MouseControl.getInstance().onMouseUp(_loc2_.parent as IMInteractive);
         }
         else
         {
            MouseControl.getInstance().onMouseUp(param1.target as IMInteractive);
         }
      }
      
      private function onMouseMoveHandler(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         if(param1.target is AbsIconMove && !((param1.target as AbsIconMove).absIconData is SkillData))
         {
            MouseControl.getInstance().onMouseDown(param1.target as IMInteractive);
            MouseControl.getInstance().onMouseMove(param1.target as IMInteractive);
            m_mouseState = 0;
         }
         removeEventListener("mouseMove",this.onMouseMoveHandler);
      }
      
      private function onClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         param1.stopPropagation();
         if(m_isLock)
         {
            MouseControl.getInstance().onClick(this);
            return;
         }
         if(!MouseControl.getInstance().isMouseDragingSomeThing() && this.m_mouseState == 1)
         {
            if(param1.target is AbsIconMove)
            {
               _loc2_ = int(getKeyCodeByGridID((param1.target as AbsIconMove).orgIndex));
               doAction(_loc2_);
            }
         }
      }
      
      private function doAction(param1:int) : void
      {
         if(param1 != 0)
         {
            KeyControl.doKeyDown(param1);
            KeyControl.doKeyUp(param1);
            CheckHallControl.getInstance().updateLastTime();
            ConnectLog.getInstance().writeLog(" return 444 ");
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("快捷键为空时，不能点击使用");
         }
      }
      
      public function onAMPChange(param1:LocalEvent = null) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:Boolean = isShowAMP();
         if(_loc4_)
         {
            _loc3_ = int(GameData.me.iCurAMP);
            _loc2_ = int(GameData.me.iMaxAMP);
            if(_loc3_ < _loc2_)
            {
               onChangeAMPState(0,_loc3_,_loc2_);
            }
            else
            {
               onChangeAMPState(1);
            }
         }
         else
         {
            onChangeAMPState(3);
         }
         RoleInfoManager.showAMP();
         this.showBeastSkillGrid();
      }
      
      public function onANPChange(param1:LocalEvent = null) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:Boolean = isShowANP();
         if(_loc4_)
         {
            _loc3_ = int(GameData.me.iCurSPV);
            _loc2_ = int(GameData.me.iMaxSPV);
            if(_loc3_ <= _loc2_)
            {
               onChangeANPState(0,_loc3_,_loc2_);
            }
         }
         else
         {
            onChangeANPState(3);
         }
      }
      
      private function onInitSpSkill() : void
      {
         m_mcSPSkill = m_mainView["fla_mcSPSkill"];
         m_mcSPSkill.visible = false;
         m_txtCoolTime = new F_label(m_mcSPSkill["fla_txtCoolTime"]);
         m_mcSpMark = m_mcSPSkill["fla_mcAMPPro"]["fla_mcMark"];
         m_mcSpMark.stop();
         m_progressSP = new F_progressBar(m_mcSPSkill["fla_mcAMPPro"]);
         m_progressSP.maxValue = 100;
         m_progressSP.visible = false;
         onChangeANPState(3);
      }
      
      private function restoreSPV(param1:int) : void
      {
         if(m_mcSPSkill.visible)
         {
            m_dealTime += param1;
            if(m_dealTime >= 1000)
            {
               if(GameData.me.iSpvRate != 0)
               {
                  if(GameData.me.iCurSPV + GameData.me.iSpvRate > GameData.me.iMaxSPV)
                  {
                     GameData.me.iCurSPV = GameData.me.iMaxSPV;
                  }
                  else
                  {
                     GameData.me.iCurSPV += GameData.me.iSpvRate;
                  }
                  if(GameData.me.iCurSPV < 0)
                  {
                     GameData.me.iCurSPV = 0;
                  }
               }
               m_dealTime = 0;
               this.refreshSpSkillCoolTime();
            }
         }
      }
      
      private function refreshSpSkillCoolTime() : void
      {
         var _loc1_:int = 0;
         if(this.m_spSkillData && this.m_spSkillData.coolTime > 0)
         {
            if(this.m_spSkillData.coolTime % 1000 == 0)
            {
               _loc1_ = this.m_spSkillData.coolTime / 1000;
            }
            else
            {
               _loc1_ = int(this.m_spSkillData.coolTime / 1000) + 1;
            }
            this.m_txtCoolTime.text = _loc1_ + "";
         }
         else
         {
            this.m_txtCoolTime.text = "";
         }
      }
      
      private function onChangeANPState(param1:int, param2:int = 0, param3:int = 100) : void
      {
         RoleInfoManager.isShowMeImage();
         m_mcSpMark.stop();
         switch(param1)
         {
            case 0:
               m_mcSPSkill.visible = true;
               m_progressSP.visible = true;
               m_progressSP.maxValue = param3;
               m_progressSP.nowValue = param2;
               m_mcSpMark.play();
               break;
            case 1:
               m_mcSPSkill.visible = true;
               m_progressSP.visible = false;
               break;
            default:
               m_mcSPSkill.visible = false;
               m_progressSP.visible = false;
               this.m_dealTime = 0;
         }
      }
      
      public function removeANPFromScene() : void
      {
         onChangeANPState(3);
      }
      
      private function onInitAMP() : void
      {
         m_mcAMP = m_mainView["fla_mcAMP"];
         m_mcAMP.visible = false;
         m_mcMaxAMP = m_mcAMP["fla_mcMaxAMP"];
         m_mcMaxAMP.visible = false;
         m_mcMaxAMP.stop();
         m_mcMark = m_mcAMP["fla_mcAMPPro"]["fla_mcMark"];
         m_mcMark.stop();
         m_progressAMP = new F_progressBar(m_mcAMP["fla_mcAMPPro"]);
         m_progressAMP.maxValue = 100;
         m_progressAMP.visible = false;
         onChangeAMPState(3);
      }
      
      private function onChangeAMPState(param1:int, param2:int = 0, param3:int = 100) : void
      {
         RoleInfoManager.isShowMeImage();
         m_mcMark.stop();
         switch(param1)
         {
            case 0:
               m_mcAMP.visible = true;
               m_progressAMP.visible = true;
               m_progressAMP.maxValue = param3;
               m_progressAMP.nowValue = param2;
               m_mcMark.play();
               m_mcMaxAMP.visible = false;
               break;
            case 1:
               m_mcAMP.visible = true;
               m_mcMaxAMP.visible = true;
               m_mcMaxAMP.play();
               m_progressAMP.visible = false;
               break;
            default:
               m_mcAMP.visible = false;
               m_mcMaxAMP.visible = false;
               m_mcMaxAMP.stop();
               m_progressAMP.visible = false;
         }
      }
      
      public function removeAMPFromScene() : void
      {
         onChangeAMPState(3);
      }
      
      public function isShowAMP() : Boolean
      {
         var _loc3_:Array = null;
         var _loc1_:SoulSlotData = SoulModel.getInstance().getSoul(GameData.me.slotID);
         if(!_loc1_)
         {
            return false;
         }
         var _loc2_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(_loc1_.itemId);
         if(_loc2_.awakeMode == 1)
         {
            _loc3_ = _loc1_.ball.soulBallSkillArr;
            if(_loc1_.ball)
            {
               if(_loc3_ && _loc3_.length >= 6 && _loc3_[5] > 0 && _loc1_.ball.awakeLevel == 5)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function isShowANP() : Boolean
      {
         var _loc1_:SoulSlotData = SoulModel.getInstance().getSoul(GameData.me.slotID);
         this.m_spSkillData = null;
         if(!_loc1_)
         {
            return false;
         }
         var _loc2_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(_loc1_.itemId);
         var _loc3_:Boolean = _loc2_.spSkillId > 0 && _loc1_.ball.quality >= 4 && SoulSkillControl.getInstance().checkActiveSpSkill(_loc1_.ball);
         if(_loc3_)
         {
            this.m_spSkillData = GameData.g_skillList.getSkill(_loc1_.ball.soulBallSkillArr[5]);
            this.refreshSpSkillCoolTime();
         }
         return _loc3_;
      }
      
      public function showTempSkillGrid(param1:Boolean = false) : void
      {
         this.m_mcTempSkill.visible = param1;
         if(LoadingConf.g_isMobile)
         {
            RoleInfoManager.showTempSkill(param1);
         }
      }
      
      public function updateTempSkillIcon(param1:SkillData) : void
      {
         m_fSkillGrid.addOrUpdateIcon(param1);
      }
      
      public function showSpaceSkillGrid(param1:Boolean = false) : void
      {
         this.m_mcSpaceSkill.visible = param1;
      }
      
      public function updateSpaceSkillIcon(param1:SkillData) : void
      {
         m_spaceSkillGrid.addOrUpdateIcon(param1);
      }
      
      private function onInitComboSkill() : void
      {
         m_mcCombo = m_mainView["fla_mcCombo"];
         m_mcCombo.visible = false;
         m_comboSkill = new F_absGrid(1,m_mcCombo["fla_mcComboSkill"]);
         m_comboEffect = m_mcCombo["fla_mcComboEffect"];
         m_comboEffect.visible = false;
         m_flagEffect = m_mcCombo["fla_mcFlagEffect"];
         m_flagEffect.visible = false;
         m_flagEffectLong = m_mcCombo["fla_mcFlagEffectLog"];
         m_flagEffectLong.visible = false;
      }
      
      public function updateComboSkill() : void
      {
         var _loc1_:SoulSlotXmlData = null;
         var _loc2_:AbsIconData = null;
         var _loc3_:SoulSlotData = SoulModel.getInstance().getSoul(GameData.me.slotID);
         var _loc4_:Boolean = isShowComboSkill();
         m_mcCombo.visible = _loc4_;
         if(_loc4_)
         {
            _loc1_ = GameData.g_soulKeyBox.getValue(_loc3_.itemId);
            _loc2_ = GameData.g_skillAll.getSkill(_loc1_.hKeySkillId);
            m_comboSkill.addOrUpdateIcon(_loc2_,8,false);
            m_comboSkill.content.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
      
      private function refreshComboSkillCD() : void
      {
         var _loc2_:AbsIconData = null;
         var _loc1_:SkillData = null;
         if(m_mcCombo.visible)
         {
            _loc2_ = m_comboSkill.getGridIcon().absIconData;
            _loc1_ = GameData.g_skillList.getSkill(_loc2_.id);
            SkillData(_loc2_).coolTime = _loc1_.coolTime;
            if(_loc1_.coolTime > 0 && !m_flagEffect.visible && !m_comboEffect.visible)
            {
               m_comboSkill.getGridIcon().iconCooldown(true);
            }
            else if(m_comboSkill.getGridIcon().isCooldown())
            {
               m_comboSkill.getGridIcon().iconActivate();
            }
         }
      }
      
      private function refreshTempSkillCD() : void
      {
         var _loc2_:AbsIconData = null;
         var _loc1_:SkillData = null;
         if(this.m_mcTempSkill.visible)
         {
            _loc2_ = m_fSkillGrid.getGridIcon().absIconData;
            _loc1_ = GameData.g_tempSkillList.getSkill(_loc2_.id);
            SkillData(_loc2_).coolTime = _loc1_.coolTime;
            if(!SkillMeActControl.getInstance().checkSkillReleaseDis())
            {
               m_fSkillGrid.content.filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               m_fSkillGrid.content.filters = null;
            }
            if(_loc1_.coolTime > 0)
            {
               m_fSkillGrid.getGridIcon().iconCooldown();
            }
            else if(m_fSkillGrid.getGridIcon().isCooldown())
            {
               m_fSkillGrid.getGridIcon().iconActivate();
            }
         }
      }
      
      private function refreshSpaceSkillCD() : void
      {
         var _loc2_:AbsIconData = null;
         var _loc1_:SkillData = null;
         if(this.m_mcSpaceSkill.visible)
         {
            _loc2_ = m_spaceSkillGrid.getGridIcon().absIconData;
            _loc1_ = GameData.g_tempSkillList.getSkill(_loc2_.id);
            SkillData(_loc2_).coolTime = _loc1_.coolTime;
            if(!SkillMeActControl.getInstance().checkSkillReleaseDis())
            {
               m_spaceSkillGrid.content.filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               m_spaceSkillGrid.content.filters = null;
            }
            if(_loc1_.coolTime > 0)
            {
               m_spaceSkillGrid.getGridIcon().iconCooldown();
            }
            else if(m_spaceSkillGrid.getGridIcon().isCooldown())
            {
               m_spaceSkillGrid.getGridIcon().iconActivate();
            }
         }
      }
      
      public function isShowComboSkill() : Boolean
      {
         var _loc1_:SoulSlotData = SoulModel.getInstance().getSoul(GameData.me.slotID);
         return SoulSkillControl.getInstance().checkActiveHSkill(_loc1_.ball);
      }
      
      public function showComboEffect(param1:Boolean = false) : void
      {
         if(param1)
         {
            if(GameData.me)
            {
               if(GameData.me.soulID == 10207)
               {
                  if(!SkillMeActControl.getInstance().checkBuff(12070400))
                  {
                     return;
                  }
               }
            }
         }
         if(this.m_mcCombo.visible)
         {
            this.m_comboEffect.visible = param1;
         }
         if(m_comboSkill)
         {
            if(param1)
            {
               m_comboSkill.content.filters = null;
            }
            else
            {
               m_comboSkill.content.filters = ColorTool.FILTER_GREY_COLOR;
            }
         }
      }
      
      public function showFlagEffect(param1:Boolean = false) : void
      {
         var _effect:MovieClip;
         var onHiden:*;
         var show:Boolean = param1;
         if(this.m_mcCombo.visible)
         {
            switch(int(GameData.me.soulID) - 10201)
            {
               case 0:
               case 2:
               case 4:
               case 6:
               case 7:
               case 8:
                  _effect = this.m_flagEffect;
                  break;
               default:
                  _effect = this.m_flagEffectLong;
            }
            if(_effect)
            {
               _effect.visible = show;
               if(show)
               {
                  onHiden = function():void
                  {
                     _effect.gotoAndStop(1);
                     _effect.visible = false;
                  };
                  _effect.addFrameScript(_effect.totalFrames - 1,onHiden);
                  _effect.gotoAndPlay(1);
               }
            }
         }
      }
   }
}

