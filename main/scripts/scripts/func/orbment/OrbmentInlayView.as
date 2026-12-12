package func.orbment
{
   import data.GameData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.newSoulSkill.OneOrbmentSkillGrid;
   import uiComponent.button.F_button;
   import uiComponent.button.F_buttonWithTip;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import wx.events.ItemClickEvent;
   
   public class OrbmentInlayView
   {
      
      public static const STONE_PAGE_LEN:int = 9;
      
      private var m_content:MovieClip;
      
      private var m_btnAll:F_button;
      
      private var m_btnPageDown:F_button;
      
      private var m_btnPageUp:F_button;
      
      private var m_textPage:F_label;
      
      private var m_textStoneNum:F_label;
      
      private var m_mcStoneVec:Vector.<OneBagStoneItem>;
      
      private var m_mcLineVec:Vector.<OneOrbmentSkillLine>;
      
      private var m_stoneKindBar:F_tabBar;
      
      private var m_stoneInfo:StoneInfoItem;
      
      private var m_astrolabe:OrbmentAstrolabeItem;
      
      private var m_btnRemove:F_buttonWithTip;
      
      private var m_btnSave:F_button;
      
      private var m_mcHoleInfo:MovieClip;
      
      private var m_textLimitName:F_label;
      
      private var m_textSlotLevel:F_label;
      
      private var m_mcSchedule:MovieClip;
      
      private var m_mcSkillInfo:MovieClip;
      
      private var m_mcOrbmentSkill:OneOrbmentSkillGrid;
      
      private var m_btnChangeOrbment:F_button;
      
      private var m_mcUseEnabled:F_itemTip;
      
      private var m_btnHoleLevelUp:F_button;
      
      private var m_stoneAttrVec:Vector.<OrbmentAttrItem>;
      
      private var m_textAttr:F_label;
      
      private var m_mcNew:MovieClip;
      
      public function OrbmentInlayView(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
         initListener();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_btnAll = new F_button(m_content["fla_btnAll"] as SimpleButton);
         m_btnPageDown = new F_button(m_content["fla_btnPageDown"] as SimpleButton);
         m_btnPageUp = new F_button(m_content["fla_btnPageUp"] as SimpleButton);
         m_textPage = new F_label(m_content["fla_textPage"] as TextField);
         m_stoneInfo = new StoneInfoItem(m_content["fla_mcStoneInfo"] as MovieClip);
         m_astrolabe = new OrbmentAstrolabeItem(m_content["fla_mcAstrolabe"] as MovieClip,1);
         m_btnRemove = new F_buttonWithTip(m_content["fla_btnRemove"]);
         m_btnRemove.tipContent = "双击星魂石可将其拆下";
         m_btnSave = new F_button(m_content["fla_btnSave"]);
         m_mcLineVec = new Vector.<OneOrbmentSkillLine>();
         m_mcSchedule = m_content["fla_mcSchedule"] as MovieClip;
         m_mcSchedule.stop();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_mcLineVec.push(new OneOrbmentSkillLine(m_content["fla_mcLine" + (_loc1_ + 1)],_loc1_ + 1));
            _loc1_++;
         }
         m_mcStoneVec = new Vector.<OneBagStoneItem>();
         _loc1_ = 0;
         while(_loc1_ < 9)
         {
            m_mcStoneVec.push(new OneBagStoneItem(m_content["fla_mcStone" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_stoneKindBar = new F_tabBar();
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            this.m_stoneKindBar.pushSimpleBtn(m_content["fla_btnStoneKind" + _loc1_] as SimpleButton);
            _loc1_++;
         }
         m_mcHoleInfo = m_content["fla_mcHoleInfo"] as MovieClip;
         m_textLimitName = new F_label(m_mcHoleInfo["fla_textLimitName"] as TextField);
         m_textSlotLevel = new F_label(m_mcHoleInfo["fla_textSlotLevel"] as TextField);
         m_btnHoleLevelUp = new F_button(m_mcHoleInfo["fla_btnHoleLevelUp"] as SimpleButton);
         m_stoneAttrVec = new Vector.<OrbmentAttrItem>();
         _loc1_ = 1;
         while(_loc1_ <= 7)
         {
            m_stoneAttrVec.push(new OrbmentAttrItem(m_mcHoleInfo["fla_mcAttrItem" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_textAttr = new F_label(m_mcHoleInfo["fla_textAttr"] as TextField);
         m_mcSkillInfo = m_content["fla_mcSkill"] as MovieClip;
         m_mcOrbmentSkill = new OneOrbmentSkillGrid(m_mcSkillInfo["fla_mcOrbmentSkill"] as MovieClip);
         m_btnChangeOrbment = new F_button(m_mcSkillInfo["fla_btnChangeOrbment"] as SimpleButton);
         m_mcUseEnabled = new F_itemTip(m_mcSkillInfo["fla_mcUseEnabled"] as MovieClip);
         m_mcUseEnabled.tipContent = "该武魂没有镶嵌星魂石，无法获得星魂技能";
         m_mcNew = m_mcSkillInfo["fla_mcNew"] as MovieClip;
         m_mcNew.mouseEnabled = false;
         m_mcNew.mouseChildren = false;
         m_mcNew.stop();
         m_mcNew.visible = false;
         m_stoneKindBar.addClickListener(onKindClick);
         m_btnAll.addEventListener("click",onAllClick);
         m_btnChangeOrbment.addEventListener("click",onChangeOrbmentSkill);
         m_btnHoleLevelUp.addEventListener("click",onLevelUpHole);
      }
      
      private function onKindClick(param1:ItemClickEvent) : void
      {
         OrbmentModule.getInstance().setInlayKind(param1.index);
      }
      
      private function onAllClick(param1:MouseEvent) : void
      {
         OrbmentModule.getInstance().setInlayKind(0);
      }
      
      private function onLevelUpHole(param1:MouseEvent) : void
      {
         OrbmentModule.getInstance().changeToHoleView();
      }
      
      private function onChangeOrbmentSkill(param1:MouseEvent) : void
      {
         OrbmentModule.getInstance().showSkillPanel();
      }
      
      private function initListener() : void
      {
         this.m_btnPageDown.addEventListener("click",onPageDown);
         this.m_btnPageUp.addEventListener("click",onPageUp);
         m_btnRemove.addEventListener("click",onRemoveStone);
         m_btnSave.addEventListener("click",onSave);
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         OrbmentModule.getInstance().changeInlayPage(-1);
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         OrbmentModule.getInstance().changeInlayPage(1);
      }
      
      public function refresh() : void
      {
         var _loc12_:int = 0;
         var _loc7_:int = 0;
         var _loc18_:int = 0;
         var _loc17_:OneOrbmentSlot = null;
         var _loc2_:OneOrbmentStone = null;
         var _loc4_:Array = null;
         var _loc9_:Object = null;
         var _loc5_:int = 0;
         var _loc3_:SoulSlotData = null;
         var _loc16_:int = 0;
         var _loc13_:Array = null;
         var _loc11_:SoulSlotXmlData = null;
         var _loc8_:Array = null;
         var _loc15_:int = 0;
         var _loc14_:Array = null;
         if(OrbmentModule.getInstance().panelData.currentShowType != 2)
         {
            this.m_content.visible = false;
            return;
         }
         if(OrbmentModule.getInstance().hasAnimation && OrbmentModule.getInstance().animationType == 1)
         {
            this.m_content.mouseChildren = false;
            this.m_mcSchedule.visible = true;
            _loc12_ = OrbmentModule.getInstance().animationCount;
            if(_loc12_ > 0)
            {
               this.m_mcSchedule.gotoAndStop(int(_loc12_ / 10));
               return;
            }
         }
         this.m_content.mouseChildren = true;
         this.m_mcSchedule.visible = false;
         if(OrbmentModule.getInstance().panelData.inlayKind == 0)
         {
            this.m_stoneKindBar.resetSelectedButton();
         }
         this.m_content.visible = true;
         var _loc6_:int = OrbmentModule.getInstance().panelData.currentInlayPage;
         this.m_textPage.text = _loc6_ + "/" + OrbmentModule.getInstance().panelData.inlayMaxPage;
         _loc7_ = 0;
         while(_loc7_ < 9)
         {
            _loc18_ = OrbmentModule.getInstance().getStoneIdByTypeAndIndex(OrbmentModule.getInstance().panelData.inlayKind,_loc6_ * 9 + _loc7_ - 9);
            if(_loc18_ == 0 || OrbmentModule.getInstance().getItemNum(_loc18_) == 0)
            {
               this.m_mcStoneVec[_loc7_].visible = false;
            }
            else
            {
               this.m_mcStoneVec[_loc7_].visible = true;
               this.m_mcStoneVec[_loc7_].resetData(_loc18_);
            }
            _loc7_++;
         }
         var _loc1_:OneOrbmentStone = OrbmentConfig.getInstance().getStoneById(OrbmentModule.getInstance().panelData.inlaySelected);
         this.m_stoneInfo.resetData(_loc1_);
         if(!_loc1_)
         {
            this.m_mcHoleInfo.visible = true;
         }
         else
         {
            this.m_mcHoleInfo.visible = false;
         }
         var _loc10_:SoulSlotData = SoulModel.getInstance().getSoul(OrbmentModule.getInstance().panelData.slotId);
         if(!_loc10_)
         {
            m_mcSkillInfo.visible = false;
            _loc7_ = 0;
            while(_loc7_ < 3)
            {
               this.m_mcLineVec[_loc7_].visible = false;
               _loc7_++;
            }
            this.m_btnRemove.enabled = false;
         }
         else
         {
            m_mcSkillInfo.visible = true;
            m_mcOrbmentSkill.refresh(_loc10_.slotId);
            if(OrbmentModule.getInstance().hasNewSkill)
            {
               this.m_mcNew.visible = true;
               this.m_mcNew.play();
            }
            else
            {
               this.m_mcNew.visible = false;
               this.m_mcNew.stop();
            }
            if(!_loc10_.ball.hasCalculateLine)
            {
               OrbmentModule.calculateLine(_loc10_.ball);
            }
            if(_loc10_.ball.hasGetOrbmentInfo)
            {
               _loc4_ = _loc10_.ball.orbmentSlotList;
               for each(_loc9_ in _loc4_)
               {
                  if(_loc9_.item != 0)
                  {
                     _loc5_++;
                  }
               }
               if(_loc5_ > 0)
               {
                  this.m_btnChangeOrbment.visible = true;
                  m_mcUseEnabled.visible = false;
               }
               else
               {
                  this.m_btnChangeOrbment.visible = false;
                  m_mcUseEnabled.visible = true;
               }
               _loc9_ = _loc4_[OrbmentModule.getInstance().selectedSlot];
               if(_loc9_ && _loc9_.item != 0)
               {
                  this.m_btnRemove.enabled = true;
               }
               else
               {
                  this.m_btnRemove.enabled = false;
               }
               if(!_loc9_)
               {
                  this.m_mcHoleInfo.visible = false;
               }
               else
               {
                  this.m_textSlotLevel.text = String(_loc9_.level);
                  _loc3_ = SoulModel.getInstance().getSoul(OrbmentModule.getInstance().panelData.slotId);
                  if(_loc3_)
                  {
                     _loc17_ = OrbmentSoulLineConfig.getInstance().getSlotData(_loc3_.ball.itemId,OrbmentModule.getInstance().selectedSlot);
                     if(_loc17_ && !_loc1_)
                     {
                        this.m_mcHoleInfo.visible = true;
                        this.m_textLimitName.text = "-" + OrbmentModule.STONE_LIMIT_NAME[_loc17_.limit] + "-";
                        if(_loc9_.level < 5)
                        {
                           this.m_btnHoleLevelUp.visible = true;
                        }
                        else
                        {
                           this.m_btnHoleLevelUp.visible = false;
                        }
                        _loc2_ = OrbmentConfig.getInstance().getStoneById(_loc9_.item);
                        if(_loc2_)
                        {
                           _loc12_ = 0;
                           _loc7_ = 1;
                           while(_loc7_ <= 7)
                           {
                              _loc16_ = _loc2_.getAttrByColor(_loc7_);
                              if(_loc16_ > 0)
                              {
                                 m_stoneAttrVec[_loc12_].visible = true;
                                 m_stoneAttrVec[_loc12_].setData(_loc7_,_loc16_);
                                 _loc12_++;
                              }
                              _loc7_++;
                           }
                           _loc12_;
                           while(_loc12_ < 7)
                           {
                              m_stoneAttrVec[_loc12_].visible = false;
                              _loc12_++;
                           }
                           m_textAttr.visible = true;
                        }
                        else
                        {
                           _loc7_ = 0;
                           while(_loc7_ < 7)
                           {
                              m_stoneAttrVec[_loc7_].visible = false;
                              _loc7_++;
                           }
                           m_textAttr.visible = false;
                        }
                     }
                     else
                     {
                        this.m_mcHoleInfo.visible = false;
                     }
                  }
                  else
                  {
                     this.m_mcHoleInfo.visible = false;
                  }
               }
            }
            else
            {
               this.m_btnRemove.enabled = false;
               this.m_mcSkillInfo.visible = false;
            }
            _loc13_ = _loc10_.ball.lineCountArr;
            if(!_loc13_)
            {
               _loc7_ = 0;
               while(_loc7_ < 3)
               {
                  this.m_mcLineVec[_loc7_].visible = false;
                  _loc7_++;
               }
            }
            else
            {
               _loc11_ = GameData.g_soulKeyBox.getValue(_loc10_.ball.itemId);
               _loc8_ = _loc11_.getSlotLine(OrbmentModule.getInstance().selectedSlot);
               _loc14_ = [];
               _loc4_ = _loc10_.ball.orbmentSlotList;
               _loc9_ = _loc4_[OrbmentModule.getInstance().selectedSlot];
               if(_loc9_)
               {
                  _loc2_ = OrbmentConfig.getInstance().getStoneById(_loc9_.item);
               }
               for each(_loc15_ in _loc8_)
               {
                  _loc14_[_loc15_] = true;
               }
               _loc7_ = 0;
               while(_loc7_ < 3)
               {
                  if(_loc14_[_loc7_ + 1])
                  {
                     this.m_mcLineVec[_loc7_].resetData(_loc13_[_loc7_ + 1],true,_loc2_,_loc1_);
                  }
                  else
                  {
                     this.m_mcLineVec[_loc7_].resetData(_loc13_[_loc7_ + 1],false);
                  }
                  _loc7_++;
               }
            }
         }
         if(OrbmentModule.getInstance().checkShouldSave())
         {
            this.m_btnSave.enabled = true;
         }
         else
         {
            this.m_btnSave.enabled = false;
         }
         this.m_astrolabe.refresh();
      }
      
      private function onRemoveStone(param1:MouseEvent) : void
      {
         OrbmentModule.getInstance().requestSetItem(0);
      }
      
      private function onSave(param1:MouseEvent) : void
      {
         OrbmentModule.getInstance().requestSave();
      }
   }
}

