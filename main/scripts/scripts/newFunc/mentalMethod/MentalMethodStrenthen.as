package newFunc.mentalMethod
{
   import cfg.Global;
   import control.MoneyControl;
   import data.GameData;
   import data.mentalMethod.MentalMethodAttrXmlData;
   import data.mentalMethod.MentalMethodData;
   import data.mentalMethod.MentalMethodStrenthenXmlData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.backpack.BackpackControl;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   
   public class MentalMethodStrenthen
   {
      
      private static const MAX_STRENTHEN_LVL:int = 100;
      
      private var m_tabBtnVec:Vector.<F_button>;
      
      private var m_tabGroup:F_tabBar;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_mainView:MovieClip;
      
      private var m_mentalMethodGrid:F_absGrid;
      
      private var m_materialGridVec:Vector.<F_absGrid>;
      
      private var m_txtOwnCount:F_label;
      
      private var m_mcRate:MovieClip;
      
      private var m_txtRate:F_label;
      
      private var m_txtRateAdd:F_label;
      
      private var m_mcBroken:MovieClip;
      
      private var m_txtBrokenTips:F_label;
      
      private var m_mcMentalMehtodBg:MovieClip;
      
      private var m_mcAttr:MovieClip;
      
      private var m_txtAttr1:F_label;
      
      private var m_txtAttr2:F_label;
      
      private var m_txtScore:F_label;
      
      private var m_btnStrenthen:SimpleButton;
      
      private var m_btnBroken:SimpleButton;
      
      private var m_soulData:SoulSlotData;
      
      private var m_slot:int;
      
      private var m_specId:String;
      
      private var m_isMaxLvl:Boolean;
      
      private var m_action:int;
      
      private var m_currStrenthenLvl:int;
      
      private var m_currBrokenLvl:int;
      
      private var m_xmlData:MentalMethodStrenthenXmlData;
      
      private var m_data:MentalMethodData;
      
      private var m_pd:PropBaseData;
      
      private var m_mcEffect:MovieClip;
      
      private var m_mcSuccess:MovieClip;
      
      private var m_mcFail:MovieClip;
      
      private var m_noEnoughItemList:Array = [];
      
      private var m_selectBoxIndex:int;
      
      private var m_mcCheckboxGroup:MovieClip;
      
      private var m_checkboxGroup:MovieClip;
      
      private var m_normal:MovieClip;
      
      private var m_select:MovieClip;
      
      public function MentalMethodStrenthen(param1:MovieClip)
      {
         super();
         m_mainView = param1;
         abs_initChildrenName();
      }
      
      private function abs_initChildrenName() : void
      {
         initGrids();
         m_btnStrenthen = m_mainView["fla_btnStrenthen"];
         m_btnBroken = m_mainView["fla_btnBroken"];
         m_mcEffect = m_mainView["fla_mcEffect"];
         m_mcFail = m_mainView["fla_mcFail"];
         m_mcSuccess = m_mainView["fla_mcSuccess"];
         m_mcEffect.gotoAndStop(1);
         m_mcEffect.visible = false;
         m_mcFail.gotoAndStop(1);
         m_mcFail.visible = false;
         m_mcSuccess.gotoAndStop(1);
         m_mcSuccess.visible = false;
         m_mcMentalMehtodBg = m_mainView["fla_mcMentalMehtodBg"];
         m_mcMentalMehtodBg.gotoAndStop(1);
         m_btnStrenthen.addEventListener("click",onStrenthenClick);
         m_btnBroken.addEventListener("click",onBrokenClick);
         m_mcBroken = m_mainView["fla_mcBroken"];
         m_mcAttr = m_mainView["fla_mcAttr"];
         m_mcRate = m_mainView["fla_mcRate"];
         var _loc1_:MovieClip = m_mainView["fla_mcOwn"];
         m_txtOwnCount = new F_label(_loc1_["fla_txtOwnCount"]);
         m_txtRate = new F_label(m_mcRate["fla_txtRate"]);
         m_txtRateAdd = new F_label(m_mcRate["fla_txtRateAdd"]);
         m_txtBrokenTips = new F_label(m_mcBroken["fla_txtBrokenTips"]);
         m_txtAttr1 = new F_label(m_mcAttr["fla_txtAttr1"]);
         m_txtAttr2 = new F_label(m_mcAttr["fla_txtAttr2"]);
         m_txtScore = new F_label(m_mainView["fla_mcScore"]["fla_txtScore"]);
         m_txtScore.text = "0";
         m_mcCheckboxGroup = m_mainView["fla_mcCheckBoxUp"] as MovieClip;
         m_checkboxGroup = m_mcCheckboxGroup["fla_checkBoxUp"] as MovieClip;
         m_checkboxGroup.addEventListener("click",onSelect);
         m_normal = m_checkboxGroup["normal"];
         m_normal.visible = true;
         m_select = m_checkboxGroup["select"];
         m_select.visible = false;
         m_selectBoxIndex = 0;
         Global.g_LocalEvents.addEventListener("updateGameMoney",onUpdateMoney);
      }
      
      private function initGrids() : void
      {
         var _loc2_:F_absGrid = null;
         var _loc1_:int = 0;
         m_materialGridVec = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            _loc2_ = new F_absGrid(_loc1_,m_mainView["fla_mcMaterial" + _loc1_]);
            m_materialGridVec.push(_loc2_);
            _loc1_++;
         }
         m_mentalMethodGrid = new F_absGrid(0,m_mainView["fla_mcMentalMethod"]);
      }
      
      private function onSelect(param1:MouseEvent) : void
      {
         m_selectBoxIndex = !m_selectBoxIndex;
         MentalMethodSend.sendChangeStrenthenOneClick(m_selectBoxIndex);
      }
      
      public function addOrCancleSelectList() : void
      {
         if(m_selectBoxIndex)
         {
            m_select.visible = true;
            m_normal.visible = false;
         }
         else
         {
            m_select.visible = false;
            m_normal.visible = true;
         }
      }
      
      private function onStrenthenClick(param1:MouseEvent) : void
      {
         if(m_isMaxLvl)
         {
            PromptControl.getInstance().autoDestroyText("强化已经达到满级");
            return;
         }
         if(m_currStrenthenLvl >= 20 && this.m_soulData.ball.soulBallLv < 100)
         {
            PromptControl.getInstance().autoDestroyText("当前武魂需要达到100级才可以强化");
            return;
         }
         doSend();
      }
      
      private function onBrokenClick(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Boolean = true;
         var _loc2_:Array = this.m_soulData.ball.mentalMethodLvlList;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            if(_loc2_[_loc4_] < this.m_currStrenthenLvl)
            {
               _loc3_ = false;
               break;
            }
            _loc4_++;
         }
         if(!_loc3_)
         {
            PromptControl.getInstance().autoDestroyText("器灵心法全部强化到" + this.m_currStrenthenLvl + "级才能突破");
            return;
         }
         doSend();
      }
      
      private function doSend() : void
      {
         var _loc1_:PropBaseData = null;
         if(this.m_noEnoughItemList.length > 0)
         {
            _loc1_ = GameData.g_propList.getProp(this.m_noEnoughItemList[0]);
            BackpackControl.getInstance().showAlert(_loc1_.itemId);
            return;
         }
         if(m_selectBoxIndex)
         {
            MentalMethodSend.sendStrenthenMentalMehtod(this.m_soulData.slotId,this.m_soulData.itemId,this.m_slot,this.m_action);
            if(this.m_action == 1)
            {
               MentalMethodControl.getInstance()._isUpState = true;
            }
         }
         else
         {
            MentalMethodControl.getInstance()._isUpState = false;
            MentalMethodSend.sendStrenthenMentalMehtod(this.m_soulData.slotId,this.m_soulData.itemId,this.m_slot,this.m_action);
         }
      }
      
      public function update() : void
      {
         this.m_soulData = SoulModel.getInstance().curShowSoul;
         this.m_slot = MentalMethodControl.getInstance().selectSlot;
         this.refreshGrid();
         refreshStrenthenInfo();
      }
      
      public function playEffect(param1:Boolean) : void
      {
         var onHiden:*;
         var isSuccess:Boolean = param1;
         if(this.m_mcEffect && !this.m_mcEffect.visible)
         {
            onHiden = function():void
            {
               var onSuccessHiden:*;
               var onFailHiden:*;
               m_mcEffect.visible = false;
               m_mcEffect.gotoAndStop(1);
               if(isSuccess)
               {
                  onSuccessHiden = function():void
                  {
                     m_mcSuccess.visible = false;
                     m_mcSuccess.gotoAndStop(1);
                  };
                  m_mcSuccess.visible = true;
                  m_mcSuccess.gotoAndPlay(1);
                  m_mcSuccess.addFrameScript(m_mcSuccess.totalFrames - 1,onSuccessHiden);
               }
               else
               {
                  onFailHiden = function():void
                  {
                     m_mcFail.visible = false;
                     m_mcFail.gotoAndStop(1);
                  };
                  m_mcFail.visible = true;
                  m_mcFail.gotoAndPlay(1);
                  m_mcFail.addFrameScript(m_mcFail.totalFrames - 1,onFailHiden);
               }
            };
            m_mcEffect.addFrameScript(m_mcEffect.totalFrames - 1,onHiden);
            m_mcEffect.visible = true;
            m_mcEffect.gotoAndPlay(1);
         }
      }
      
      private function onUpdateMoney(param1:LocalEvent) : void
      {
         this.m_txtOwnCount.text = MoneyControl.getInstance().sycee.toString();
      }
      
      public function refreshGrid() : void
      {
         m_specId = this.m_soulData.ball.mentalMethodList[this.m_slot - 1];
         if(this.m_slot < 5)
         {
            m_mcMentalMehtodBg.gotoAndStop(1);
         }
         else
         {
            m_mcMentalMehtodBg.gotoAndStop(2);
         }
         if(m_specId != "")
         {
            m_data = MentalMethodControl.getInstance().getMentalMethodData(m_specId);
            m_pd = GameData.g_propList.getProp(m_data.itemId);
            if(m_pd)
            {
               m_pd.quality = m_data.quality;
               m_pd.mentalMethodEntryList = m_data.entryList;
               m_pd.specId = m_data.specId;
            }
            m_mentalMethodGrid.addOrUpdateIcon(m_pd);
         }
         else
         {
            this.m_data = null;
            m_mentalMethodGrid.addOrUpdateIcon(null);
         }
      }
      
      public function refreshStrenthenInfo(param1:Boolean = false) : void
      {
         var _loc2_:MentalMethodStrenthenXmlData = null;
         this.m_currStrenthenLvl = MentalMethodControl.getInstance().getMentalMethodStrenthenLvlBySlot(this.m_slot,this.m_soulData);
         this.m_currBrokenLvl = this.m_soulData.ball.mentalMethodBrokenLvlList[this.m_slot - 1];
         this.m_isMaxLvl = this.m_currStrenthenLvl >= 100;
         this.m_xmlData = SoulModel.getInstance().getMentalMethodStrenthen().getValue(this.m_currStrenthenLvl);
         if(this.m_currStrenthenLvl == 0)
         {
            this.m_xmlData = SoulModel.getInstance().getMentalMethodStrenthen().getValue(this.m_currStrenthenLvl + 1);
         }
         if(this.m_xmlData.brokenCost && this.m_xmlData.brokenCost.length > 0 && this.m_currBrokenLvl < this.m_currStrenthenLvl)
         {
            this.m_action = 2;
            this.refreshCost(m_xmlData.brokenCost);
         }
         else
         {
            this.m_action = 1;
            if(!this.m_isMaxLvl)
            {
               _loc2_ = SoulModel.getInstance().getMentalMethodStrenthen().getValue(this.m_currStrenthenLvl + 1);
               this.refreshCost(_loc2_.strenthenCost);
            }
            this.refreshAttr();
         }
         if(this.m_pd)
         {
            this.m_pd.mentalMethodSlotLvl = this.m_currStrenthenLvl;
         }
         this.m_btnBroken.visible = this.m_action == 2;
         this.m_btnStrenthen.visible = this.m_action == 1;
         this.m_mcBroken.visible = this.m_action == 2;
         m_txtBrokenTips.text = "突破提高强化上限等级到" + (this.m_currStrenthenLvl + 20) + "级";
         this.m_mcRate.visible = this.m_action == 1;
         this.m_mcAttr.visible = this.m_action == 1;
         onUpdateMoney(null);
         this.setRateInfo();
         this.m_txtScore.text = MentalMethodControl.getInstance().getMentalMehtodScore();
         m_mcCheckboxGroup.visible = this.m_action != 2;
         MentalMethodControl.getInstance()._currentAction = this.m_action;
         m_selectBoxIndex = MentalMethodControl.getInstance().strenThenOneClick;
         this.addOrCancleSelectList();
      }
      
      private function setRateInfo() : void
      {
         this.m_txtRate.text = "成功率:" + this.m_soulData.ball.mentalMethodRateList[this.m_slot - 1] + "%";
         this.m_txtRateAdd.text = "失败后增加" + this.m_xmlData.failRate * 100 + "%";
      }
      
      private function refreshAttr() : void
      {
         var _loc1_:String = "强化 +" + this.m_currStrenthenLvl;
         var _loc2_:String = "强化 +" + (this.m_currStrenthenLvl + 1);
         var _loc3_:Array = [];
         if(this.m_data)
         {
            _loc3_ = m_data.entryList;
         }
         if(this.m_isMaxLvl)
         {
            _loc2_ = "强化已达满级";
         }
         else
         {
            _loc2_ += getAttrDesc(_loc3_,this.m_currStrenthenLvl + 1);
         }
         _loc1_ += getAttrDesc(_loc3_,this.m_currStrenthenLvl);
         this.m_txtAttr1.htmlText = _loc1_;
         this.m_txtAttr2.htmlText = _loc2_;
      }
      
      private function getAttrDesc(param1:Array, param2:int) : String
      {
         var _loc6_:MentalMethodAttrXmlData = null;
         var _loc4_:int = 0;
         var _loc3_:String = "";
         var _loc5_:Number = 0;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc6_ = SoulModel.getInstance().getMentalMethodAttr().getValue(param1[_loc4_]);
            _loc5_ = MentalMethodControl.getInstance().getEntryAttrValue(this.m_data,param1[_loc4_],param2);
            if(_loc6_.percentage)
            {
               _loc3_ = _loc3_ + "\n" + _loc6_.name + " " + (_loc5_ * 100).toFixed(2) + "%";
            }
            else
            {
               _loc3_ = _loc3_ + "\n" + _loc6_.name + " " + _loc5_.toFixed(2);
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function refreshCost(param1:Array) : void
      {
         var _loc8_:F_absGrid = null;
         var _loc2_:PropBaseData = null;
         var _loc5_:Array = null;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         m_noEnoughItemList = [];
         _loc4_ = 0;
         while(_loc4_ < m_materialGridVec.length)
         {
            _loc8_ = m_materialGridVec[_loc4_];
            _loc8_.content.filters = null;
            _loc5_ = param1[_loc4_];
            if(_loc5_)
            {
               _loc3_ = int(_loc5_[0]);
               _loc2_ = GameData.g_propList.getProp(_loc3_);
               _loc7_ = int(_loc5_[1]);
               if(_loc3_ == 1)
               {
                  _loc6_ = int(MoneyControl.getInstance().sycee);
               }
               else
               {
                  _loc6_ = MentalMethodControl.getInstance().getMetarialCount(_loc3_);
               }
               if(_loc6_ < _loc7_)
               {
                  _loc8_.content.filters = ColorTool.FILTER_GREY_COLOR;
                  m_noEnoughItemList.push(_loc3_);
               }
               _loc8_.addOrUpdateIcon(_loc2_);
               _loc8_.setForceIconText(_loc7_.toString());
            }
            else
            {
               _loc8_.addOrUpdateIcon(null);
            }
            _loc4_++;
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_mainView.visible = param1;
      }
   }
}

