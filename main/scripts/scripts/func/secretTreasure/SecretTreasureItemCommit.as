package func.secretTreasure
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.events.MouseEvent;
   import func.yuandan2015.Yuandan2015ConfigData;
   import func.yuandan2015.Yuandan2015ConfigDataItem;
   import func.yuandan2015.Yuandan2015Data;
   import func.yuandan2015.Yuandan2015Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_limitNumberInput;
   
   public class SecretTreasureItemCommit extends CommonWindow
   {
      
      private var m_grid:F_absGrid;
      
      private var m_btnSure:F_button;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var m_input:F_limitNumberInput;
      
      private var m_index:int;
      
      private var m_gunziVec:Vector.<F_absGrid>;
      
      private var m_rewardIndex:int;
      
      private var m_funcData:Yuandan2015Data;
      
      private var m_alert:Boolean = false;
      
      public function SecretTreasureItemCommit()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mainView.x = -13;
         m_mainView.y = -25;
         m_prePageBtn = new F_button(m_mainView["fla_btnPrePage"]);
         m_nextPageBtn = new F_button(m_mainView["fla_btnNextPage"]);
         m_btnSure = new F_button(m_mainView["fla_onSure"]);
         m_prePageBtn.addEventListener("click",onNumberButtonClick);
         m_nextPageBtn.addEventListener("click",onNumberButtonClick);
         m_btnSure.addEventListener("click",onSure);
         m_gunziVec = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_gunziVec.push(new F_absGrid(0,m_mainView["fla_grid" + _loc1_]));
            _loc1_++;
         }
         m_input = new F_limitNumberInput(m_mainView["fla_textPageNum"]);
         refresh();
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         var _num:int;
         var _flag:Boolean;
         var i:int;
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var j:int;
         var _propId:int;
         var _prop:PropBaseData;
         var _evt:MouseEvent = param1;
         var realRequest:* = function():void
         {
            var _loc1_:PromptMsgCanCallBack = null;
            PromptWindowControl.getInstance().removePromptsByPromptMessage(PromptMsgCanCallBack);
            if(m_funcData.tip && _flag)
            {
               _loc1_ = new PromptMsgCanCallBack("最高资源不可替代其他资源进行兑换","提示",1);
               _loc1_.yesLabel = "知道了";
               PromptWindowControl.getInstance().prompt(_loc1_);
            }
            else
            {
               Yuandan2015Send.request_eggs_exch(_dataItem.id,_dataItem.exchageCoinArr.length,_readyArr,_num);
            }
         };
         var _dataItem:Yuandan2015ConfigDataItem = Yuandan2015ConfigData.getInstance().getItem(m_rewardIndex);
         var _readyArr:Array = m_funcData.getCanExchangeArr(_dataItem.id);
         if(_readyArr == null)
         {
            PromptControl.getInstance().autoDestroyText("资源不足");
         }
         else
         {
            _flag = false;
            i = 0;
            while(i < _dataItem.exchageCoinArr.length)
            {
               if(_dataItem.exchageCoinArr[i] != _readyArr[i])
               {
                  _flag = true;
               }
               i = i + 1;
            }
            if(!m_alert)
            {
               if(_flag)
               {
                  _str = "高级资源可以代替低级资源，每兑换一个则需要消耗如下材料:";
                  _num = 1;
               }
               else
               {
                  _str = "每兑换一个则需要消耗如下材料：";
                  _num = int(this.m_input.text);
               }
               _prompt = new PromptMsgCanCallBack(_str,"系统提示",4);
               _prompt.yesLabel = "确认";
               _prompt.noLabel = "取消";
               _prompt.checkLabel = "本次登录不再提示";
               _prompt.checkBoxCallBack = onCheckBoxCallBack;
               _prompt.yesCallBack = realRequest;
               j = 0;
               while(j < _readyArr.length)
               {
                  _propId = int(Yuandan2015Data.REWARD_ITEM[_readyArr[j] - 1]);
                  _prop = GameData.g_propList.getProp(_propId);
                  _prompt.pustProp(_prop);
                  j = j + 1;
               }
               PromptWindowControl.getInstance().prompt(_prompt);
            }
            else if(_flag)
            {
               _str = "高级资源可以代替低级资源，每兑换一个则需要消耗如下材料:";
               _num = 1;
               _prompt = new PromptMsgCanCallBack(_str,"系统提示",4);
               _prompt.yesLabel = "确认";
               _prompt.noLabel = "取消";
               _prompt.yesCallBack = realRequest;
               j = 0;
               while(j < _readyArr.length)
               {
                  _propId = int(Yuandan2015Data.REWARD_ITEM[_readyArr[j] - 1]);
                  _prop = GameData.g_propList.getProp(_propId);
                  _prompt.pustProp(_prop);
                  j = j + 1;
               }
               PromptWindowControl.getInstance().prompt(_prompt);
            }
            else
            {
               _num = int(this.m_input.text);
               realRequest();
            }
            this.hide();
         }
      }
      
      private function onNumberButtonClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this.m_input.text);
         switch(param1.target)
         {
            case this.m_nextPageBtn:
               _loc2_ += 1;
               break;
            case this.m_prePageBtn:
               _loc2_--;
         }
         if(_loc2_ <= 0)
         {
            _loc2_ = 1;
         }
         this.m_input.setTextWithDispatch(String(_loc2_));
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         m_alert = param1;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SecretExcavationTreasure";
         mainViewClass = "SJ_TeasureExchange_MC";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         refresh();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         this.setFocus(true);
         refresh();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
         this.setFocus(false);
      }
      
      override public function setFocus(param1:Boolean) : void
      {
         super.setFocus(param1);
         this.m_input.sem_textocus(param1);
         this.m_input.setSelection(this.m_input.text.length,this.m_input.text.length);
      }
      
      public function refresh() : void
      {
         var _loc1_:int = 0;
         var _loc2_:PropBaseData = null;
         if(!m_mainView)
         {
            return;
         }
         var _loc3_:Yuandan2015ConfigDataItem = Yuandan2015ConfigData.getInstance().getItem(m_rewardIndex);
         _loc1_ = 0;
         while(_loc1_ < m_gunziVec.length)
         {
            if(_loc3_.propVec.length == 1)
            {
               m_gunziVec[0].x = 500;
            }
            else
            {
               m_gunziVec[0].x = 468;
            }
            if(_loc1_ >= _loc3_.propVec.length)
            {
               m_gunziVec[_loc1_].visible = false;
            }
            else
            {
               m_gunziVec[_loc1_].visible = true;
               _loc2_ = _loc3_.propVec[_loc1_];
               _loc2_.curHeapNum = _loc3_.getRewardList[0][1];
               m_gunziVec[_loc1_].addOrUpdateIcon(_loc2_);
            }
            _loc1_++;
         }
         m_input.limitMaxNum = _loc3_.limitExch;
         this.m_input.setTextWithDispatch("1");
      }
      
      public function setDate(param1:int, param2:Yuandan2015Data) : void
      {
         m_rewardIndex = param1;
         m_funcData = param2;
      }
   }
}

