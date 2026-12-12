package newFunc.mentalMethod
{
   import cfg.Global;
   import control.MoneyControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.mentalMethod.MentalMethodData;
   import data.mentalMethod.MentalMethodXmlData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.checkBox.F_checkBoxGroup;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class MentalMethodResolve
   {
      
      private static var RETURN_COST:Array = [0,100,300,1000,2000,5000];
      
      private var m_mainView:MovieClip;
      
      private var m_mcBatch:MovieClip;
      
      private var m_txtBatchCount:F_label;
      
      private var m_mentalMethodGrid:F_absGrid;
      
      private var m_txtGetCount:F_label;
      
      private var m_txtOwnCount:F_label;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_mcGet:MovieClip;
      
      private var m_slot:int;
      
      private var m_resolveData:MentalMethodData;
      
      private var m_specIdList:Array = [];
      
      private var m_batchList:Array = [];
      
      private var m_alert:Boolean;
      
      private var m_returnCost:int;
      
      public function MentalMethodResolve(param1:MovieClip)
      {
         super();
         m_mainView = param1;
         abs_initChildrenName();
      }
      
      private function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         m_mcBatch = m_mainView["fla_mcBatch"];
         m_txtBatchCount = new F_label(m_mcBatch["fla_txtBatchCount"]);
         m_btnResolve = m_mainView["fla_btnResolve"];
         m_btnResolve.addEventListener("click",onResolveClick);
         var _loc2_:MovieClip = m_mainView["fla_mcOwn"];
         m_txtOwnCount = new F_label(_loc2_["fla_txtOwnCount"]);
         m_mcGet = m_mainView["fla_mcGet"];
         m_txtGetCount = new F_label(m_mcGet["fla_txtGetCount"]);
         m_mentalMethodGrid = new F_absGrid(0,m_mainView["fla_mcMentalMethod"]);
         m_checkboxGroup = new F_checkBoxGroup();
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_checkboxGroup.pushCheckBoxMc(m_mainView["fla_checkBox" + _loc1_] as MovieClip);
            _loc1_++;
         }
         m_checkboxGroup.selectLimit = 4;
         m_checkboxGroup.addEventListener("click",onCheckBoxClick);
         Global.g_LocalEvents.addEventListener("updateGameMoney",onUpdateMoney);
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         m_specIdList = [];
         var _loc2_:Array = m_checkboxGroup.getSelectedArr();
         trace("批量勾选了" + _loc2_.length + "个类型");
         if(_loc2_.length > 0)
         {
            MentalMethodControl.getInstance().isBatchResolve = true;
            this.refreshStatus();
            this.refreshReturnCost();
         }
         else
         {
            MentalMethodControl.getInstance().updateResolveInfo();
         }
      }
      
      private function onResolveClick(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(m_specIdList.length == 0)
         {
            PromptControl.getInstance().autoDestroyText("请选择需要分解的心法");
            return;
         }
         if(!m_alert)
         {
            _loc3_ = "心法分解后会消失，是否确认分解？";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",4,confirmResolve);
            _loc2_.checkLabel = "本次登录不再提示";
            _loc2_.checkBoxCallBack = onCheckBoxCallBack;
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         else
         {
            confirmResolve();
         }
      }
      
      private function confirmResolve() : void
      {
         MentalMethodSend.sendResolveMentalMehtod(m_specIdList);
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         m_alert = param1;
      }
      
      public function update() : void
      {
         m_slot = MentalMethodControl.getInstance().selectSlot;
         this.m_resolveData = null;
         this.m_mentalMethodGrid.addOrUpdateIcon(null);
         this.m_specIdList = [];
         this.m_batchList = [];
         this.m_checkboxGroup.cleanSelected();
         this.refreshStatus();
         this.m_returnCost = 0;
         this.setReturnCost();
         this.onUpdateMoney(null);
      }
      
      private function refreshStatus() : void
      {
         this.m_mentalMethodGrid.visible = this.m_checkboxGroup.getSelectedArr().length == 0;
         this.m_mcBatch.visible = this.m_checkboxGroup.getSelectedArr().length > 0;
      }
      
      private function refreshReturnCost() : void
      {
         var _loc2_:MentalMethodData = null;
         var _loc4_:MentalMethodXmlData = null;
         var _loc3_:int = 0;
         var _loc1_:Array = MentalMethodControl.getInstance().getShowMentalMethodList();
         this.m_returnCost = 0;
         this.m_specIdList = [];
         this.m_batchList = [];
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            if(_loc1_[_loc3_] is MentalMethodData)
            {
               _loc2_ = _loc1_[_loc3_];
               if(_loc2_.isWear == 0 && _loc2_.quality <= 4 && checkSelectQuality(_loc2_.quality))
               {
                  _loc4_ = SoulModel.getInstance().getMentalMethod().getValue(_loc2_.itemId);
                  if(_loc4_.slotId == this.m_slot)
                  {
                     this.m_returnCost += RETURN_COST[_loc2_.quality];
                     this.m_specIdList.push(_loc2_.specId);
                     this.m_batchList.push(_loc2_);
                  }
               }
            }
            _loc3_++;
         }
         setReturnCost();
         MentalMethodControl.getInstance().selectBatchResolve(m_batchList);
      }
      
      private function setReturnCost() : void
      {
         this.m_txtGetCount.text = this.m_returnCost.toString();
         this.m_txtBatchCount.text = "共批量选取" + this.m_specIdList.length + "个对应品质心法";
      }
      
      private function checkSelectQuality(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         if(param1 < 1 || param1 > 4)
         {
            return false;
         }
         _loc2_ = 0;
         while(_loc2_ < this.m_checkboxGroup.getSelectedArr().length)
         {
            if(param1 == this.m_checkboxGroup.getSelectedArr()[_loc2_])
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function selectResolveMentalMethodData(param1:MentalMethodData, param2:Boolean = true) : void
      {
         var _loc3_:PropBaseData = null;
         var _loc4_:int = 0;
         if(!param2)
         {
            this.m_resolveData = null;
            _loc4_ = 0;
            while(_loc4_ < this.m_specIdList.length)
            {
               if(this.m_specIdList[_loc4_] == param1.specId)
               {
                  this.m_specIdList.splice(_loc4_,1);
                  if(MentalMethodControl.getInstance().isBatchResolve)
                  {
                     this.m_returnCost -= RETURN_COST[param1.quality];
                  }
                  else
                  {
                     this.m_returnCost = 0;
                  }
                  break;
               }
               _loc4_++;
            }
         }
         else
         {
            if(!MentalMethodControl.getInstance().isBatchResolve)
            {
               this.m_specIdList = [];
            }
            this.m_resolveData = param1;
            this.m_specIdList.push(param1.specId);
            if(MentalMethodControl.getInstance().isBatchResolve)
            {
               this.m_returnCost += RETURN_COST[param1.quality];
            }
            else
            {
               this.m_returnCost = RETURN_COST[param1.quality];
            }
            _loc3_ = GameData.g_propList.getProp(param1.itemId);
            _loc3_.quality = param1.quality;
            _loc3_.mentalMethodEntryList = param1.entryList;
            _loc3_.specId = param1.specId;
         }
         this.m_mentalMethodGrid.addOrUpdateIcon(_loc3_);
         this.setReturnCost();
      }
      
      private function onUpdateMoney(param1:LocalEvent) : void
      {
         this.m_txtOwnCount.text = MoneyControl.getInstance().exploit.toString();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_mainView.visible = param1;
      }
   }
}

