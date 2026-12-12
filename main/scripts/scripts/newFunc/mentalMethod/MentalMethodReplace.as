package newFunc.mentalMethod
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.mentalMethod.MentalMethodAttrXmlData;
   import data.mentalMethod.MentalMethodData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import ui.backpack.BackpackControl;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   
   public class MentalMethodReplace
   {
      
      public static var UNEQUIP_ITEM_ID:int = 6610010;
      
      private var m_mainView:MovieClip;
      
      private var m_mentalMethodGrid1:F_absGrid;
      
      private var m_mentalMethodGrid2:F_absGrid;
      
      private var m_unEquipGrid:F_absGrid;
      
      private var m_mcMentalMehtodBg1:MovieClip;
      
      private var m_mcMentalMehtodBg2:MovieClip;
      
      private var m_txtSlotLvl1:F_label;
      
      private var m_txtSlotLvl2:F_label;
      
      private var m_mcAttr:MovieClip;
      
      private var m_txtAttr1:F_label;
      
      private var m_txtAttr2:F_label;
      
      private var m_txtScore:F_label;
      
      private var m_mcChangeScore:MovieClip;
      
      private var m_txtChangeScore:F_label;
      
      private var m_btnReplace:SimpleButton;
      
      private var m_btnUnEquip:SimpleButton;
      
      private var m_slot:int;
      
      private var m_soulData:SoulSlotData;
      
      private var m_slotLvl:int;
      
      private var m_equipData:MentalMethodData;
      
      private var m_replaceData:MentalMethodData;
      
      private var m_unquipItem:PropBaseData;
      
      private var m_score:int;
      
      public function MentalMethodReplace(param1:MovieClip)
      {
         super();
         m_mainView = param1;
         abs_initChildrenName();
      }
      
      private function abs_initChildrenName() : void
      {
         initGrids();
         m_btnReplace = m_mainView["fla_btnReplace"];
         m_btnReplace.addEventListener("click",onReplaceClick);
         m_btnUnEquip = m_mainView["fla_btnUnEquip"];
         m_btnUnEquip.addEventListener("click",onUnEquipClick);
         m_mcAttr = m_mainView["fla_mcAttr"];
         m_txtAttr1 = new F_label(m_mcAttr["fla_txtAttr1"]);
         m_txtAttr2 = new F_label(m_mcAttr["fla_txtAttr2"]);
         m_txtScore = new F_label(m_mainView["fla_mcScore"]["fla_txtScore"]);
         m_txtScore.text = "0";
         m_mcChangeScore = m_mainView["fla_mcChangeScore"];
         m_txtChangeScore = new F_label(m_mcChangeScore["fla_txtChangeScore"]);
         m_mcChangeScore.visible = false;
         m_txtSlotLvl1 = new F_label(m_mainView["fla_txtLvl1"]);
         m_txtSlotLvl2 = new F_label(m_mainView["fla_txtLvl2"]);
         m_mcMentalMehtodBg1 = m_mainView["fla_mcMentalMehtodBg1"];
         m_mcMentalMehtodBg1.gotoAndStop(1);
         m_mcMentalMehtodBg2 = m_mainView["fla_mcMentalMehtodBg2"];
         m_mcMentalMehtodBg2.gotoAndStop(1);
      }
      
      private function initGrids() : void
      {
         m_mentalMethodGrid1 = new F_absGrid(0,m_mainView["fla_mcMentalMethod1"]);
         m_mentalMethodGrid2 = new F_absGrid(0,m_mainView["fla_mcMentalMethod2"]);
         m_unEquipGrid = new F_absGrid(0,m_mainView["fla_mcUnEquipGrid"]);
         this.m_unquipItem = GameData.g_propList.getProp(UNEQUIP_ITEM_ID);
         m_unEquipGrid.addOrUpdateIcon(this.m_unquipItem);
      }
      
      private function onReplaceClick(param1:MouseEvent) : void
      {
         if(!this.m_replaceData)
         {
            PromptControl.getInstance().autoDestroyText("请选择替换心法");
            return;
         }
         if(this.m_equipData && this.m_equipData.quality > this.m_replaceData.quality)
         {
            PromptControl.getInstance().autoDestroyText("选择的心法品质不能低于当前心法品质");
            return;
         }
         var _loc2_:String = "";
         if(this.m_equipData)
         {
            _loc2_ = this.m_equipData.specId;
         }
         MentalMethodSend.sendReplaceMentalMehtod(this.m_soulData.slotId,this.m_soulData.itemId,this.m_slot,_loc2_,this.m_replaceData.specId);
      }
      
      private function onUnEquipClick(param1:MouseEvent) : void
      {
         var _loc2_:MallData = null;
         if(!this.m_equipData)
         {
            PromptControl.getInstance().autoDestroyText("当前孔没有心法");
            return;
         }
         var _loc4_:int = MentalMethodControl.getInstance().getMetarialCount(UNEQUIP_ITEM_ID);
         if(_loc4_ == 0)
         {
            BackpackControl.getInstance().showAlert(this.m_unquipItem.itemId);
            _loc2_ = MallDataControl.getInstance().getMallDataById(this.m_unquipItem.itemId);
            if(_loc2_ == null)
            {
               PromptControl.getInstance().autoDestroyText(_prop.name + "不存在");
               return;
            }
            ShopControl.getInstance().openBuyWindow(this.m_unquipItem,0,0,_loc2_,true);
            return;
         }
         var _loc3_:PromptMsgCanCallBack = new PromptMsgCanCallBack("是否消耗1个<font color=\'#FF0000\'>" + this.m_unquipItem.name + "</font>道具卸下当前心法？","提示",4);
         _loc3_.yesLabel = "确定";
         _loc3_.yesCallBack = doUnEquip;
         _loc3_.noLabel = "取消";
         PromptWindowControl.getInstance().prompt(_loc3_);
      }
      
      private function doUnEquip() : void
      {
         MentalMethodSend.sendUnEquipMentalMehtod(this.m_soulData.slotId,this.m_slot);
      }
      
      public function update() : void
      {
         this.m_soulData = SoulModel.getInstance().curShowSoul;
         this.m_slot = MentalMethodControl.getInstance().selectSlot;
         m_slotLvl = m_soulData.ball.mentalMethodLvlList[this.m_slot - 1];
         if(m_slotLvl > 0)
         {
            m_txtSlotLvl1.text = "Lv" + m_slotLvl;
            m_txtSlotLvl2.text = "Lv" + m_slotLvl;
         }
         else
         {
            m_txtSlotLvl1.text = "";
            m_txtSlotLvl2.text = "";
         }
         this.refreshGrid();
         this.refreshCost();
         this.m_score = MentalMethodControl.getInstance().getMentalMehtodScore();
         this.m_txtScore.text = this.m_score.toString();
      }
      
      public function refreshGrid() : void
      {
         var _loc1_:PropBaseData = null;
         var _loc2_:String = this.m_soulData.ball.mentalMethodList[this.m_slot - 1];
         if(this.m_slot < 5)
         {
            m_mcMentalMehtodBg1.gotoAndStop(1);
            m_mcMentalMehtodBg2.gotoAndStop(1);
         }
         else
         {
            m_mcMentalMehtodBg1.gotoAndStop(2);
            m_mcMentalMehtodBg2.gotoAndStop(2);
         }
         if(_loc2_ != "")
         {
            this.m_equipData = MentalMethodControl.getInstance().getMentalMethodData(_loc2_);
            _loc1_ = GameData.g_propList.getProp(this.m_equipData.itemId);
            if(_loc1_)
            {
               _loc1_.quality = this.m_equipData.quality;
               _loc1_.mentalMethodEntryList = this.m_equipData.entryList;
               _loc1_.specId = this.m_equipData.specId;
               _loc1_.mentalMethodSlotLvl = m_slotLvl;
            }
            m_mentalMethodGrid1.addOrUpdateIcon(_loc1_);
         }
         else
         {
            this.m_equipData = null;
            m_mentalMethodGrid1.addOrUpdateIcon(null);
         }
         m_mentalMethodGrid2.addOrUpdateIcon(null);
         this.refreshEquipAttr();
         this.m_txtAttr2.htmlText = "";
         this.m_mcChangeScore.visible = false;
      }
      
      private function refreshEquipAttr() : void
      {
         var _loc1_:String = "当前心法";
         if(this.m_equipData)
         {
            _loc1_ += this.getAttrDesc(this.m_equipData);
         }
         this.m_txtAttr1.htmlText = _loc1_;
      }
      
      private function refreshReplaceAttr() : void
      {
         var _loc1_:String = "替换后心法";
         _loc1_ += this.getAttrDesc(this.m_replaceData);
         this.m_txtAttr2.htmlText = _loc1_;
      }
      
      private function getAttrDesc(param1:MentalMethodData) : String
      {
         var _loc6_:MentalMethodAttrXmlData = null;
         var _loc4_:int = 0;
         var _loc3_:String = "";
         var _loc5_:Number = 0;
         var _loc2_:Array = param1.entryList;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc6_ = SoulModel.getInstance().getMentalMethodAttr().getValue(_loc2_[_loc4_]);
            _loc5_ = MentalMethodControl.getInstance().getEntryAttrValue(param1,_loc2_[_loc4_],m_slotLvl);
            if(_loc6_.percentage)
            {
               _loc3_ = _loc3_ + "\n" + _loc6_.name + "" + (_loc5_ * 100).toFixed(2) + "%";
            }
            else
            {
               _loc3_ = _loc3_ + "\n" + _loc6_.name + " " + _loc5_.toFixed(2);
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function replaceMentalMethodData(param1:MentalMethodData) : void
      {
         this.m_replaceData = param1;
         var _loc2_:PropBaseData = GameData.g_propList.getProp(param1.itemId);
         if(_loc2_)
         {
            _loc2_.quality = param1.quality;
            _loc2_.mentalMethodEntryList = param1.entryList;
            _loc2_.specId = param1.specId;
            _loc2_.mentalMethodSlotLvl = m_slotLvl;
         }
         m_mentalMethodGrid2.addOrUpdateIcon(_loc2_);
         this.refreshReplaceAttr();
         this.showScorePreview();
      }
      
      private function showScorePreview() : void
      {
         var _loc2_:String = null;
         var _loc3_:int = 0;
         var _loc1_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < this.m_soulData.ball.mentalMethodList.length)
         {
            _loc2_ = this.m_soulData.ball.mentalMethodList[_loc3_];
            if(this.m_equipData)
            {
               if(_loc2_ != this.m_equipData.specId)
               {
                  _loc1_[_loc3_] = _loc2_;
               }
               else
               {
                  _loc1_[_loc3_] = this.m_replaceData.specId;
               }
            }
            else if(this.m_slot == _loc3_ + 1)
            {
               _loc1_[_loc3_] = this.m_replaceData.specId;
            }
            else
            {
               _loc1_[_loc3_] = _loc2_;
            }
            _loc3_++;
         }
         var _loc4_:int = MentalMethodControl.getInstance().getMentalMehtodScore(_loc1_);
         if(this.m_score > _loc4_)
         {
            this.m_txtChangeScore.htmlText = "<font color=\'#ff0000\'>" + _loc4_.toString() + "</font>";
         }
         else if(this.m_score < _loc4_)
         {
            this.m_txtChangeScore.htmlText = "<font color=\'#00ff00\'>" + _loc4_.toString() + "</font>";
         }
         else
         {
            this.m_txtChangeScore.htmlText = "<font color=\'#ffffff\'>" + _loc4_.toString() + "</font>";
         }
         this.m_mcChangeScore.visible = true;
      }
      
      public function refreshCost() : void
      {
         var _loc1_:int = MentalMethodControl.getInstance().getMetarialCount(UNEQUIP_ITEM_ID);
         if(_loc1_ < 1)
         {
            this.m_unEquipGrid.content.filters = ColorTool.FILTER_GREY_COLOR;
            this.m_unEquipGrid.setForceIconText("");
         }
         else
         {
            this.m_unEquipGrid.content.filters = null;
            this.m_unEquipGrid.setForceIconText(_loc1_);
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_mainView.visible = param1;
      }
   }
}

