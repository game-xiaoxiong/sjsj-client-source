package func.secretTreasure
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.yuandan2015.Yuandan2015ConfigData;
   import func.yuandan2015.Yuandan2015ConfigDataItem;
   import func.yuandan2015.Yuandan2015Data;
   import func.yuandan2015.Yuandan2015Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   
   public class SecretTreasureItem
   {
      
      private var m_gridCoinVec:Vector.<F_absGrid>;
      
      private var m_btnReward:F_button;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_txtgridVec:Vector.<TextField>;
      
      private var m_mcExchange:MovieClip;
      
      private var m_funcData:Yuandan2015Data;
      
      private var m_uiIndex:int;
      
      private var m_content:MovieClip;
      
      private var m_tip:F_itemTip;
      
      public function SecretTreasureItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_mcExchange = m_content["fla_mcExchanged"];
         m_mcExchange.mouseChildren = false;
         m_mcExchange.mouseEnabled = false;
         m_mcExchange.visible = false;
         m_gridCoinVec = new Vector.<F_absGrid>();
         m_btnReward = new F_button(m_content["fla_btnReward"]);
         m_btnReward.addEventListener("click",onRewardClickNew);
         m_gridVec = new Vector.<F_absGrid>();
         m_txtgridVec = new Vector.<TextField>();
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_gridVec.push(new F_absGrid(0,m_content["fla_grid" + _loc1_]));
            m_gridCoinVec.push(new F_absGrid(0,m_content["fla_mcKeng" + _loc1_]));
            m_txtgridVec.push(m_content["fla_txtKeng" + _loc1_]);
            _loc1_++;
         }
         m_tip = new F_itemTip(m_content["fla_btnReward"]);
         m_tip.tipWidth = 100;
         m_content.addEventListener("click",onRewardClickNew);
         m_content.buttonMode = true;
      }
      
      private function onRewardClickNew(param1:MouseEvent) : void
      {
         var _readyArr:Array;
         var _flag:Boolean;
         var i:int;
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var j:int;
         var _propId:int;
         var _prop:PropBaseData;
         var realRequest:*;
         var evt:MouseEvent = param1;
         var _dataItem:Yuandan2015ConfigDataItem = Yuandan2015ConfigData.getInstance().getItem(m_uiIndex);
         if(_dataItem.limitExch == 1)
         {
            realRequest = function():void
            {
               var _loc1_:PromptMsgCanCallBack = null;
               PromptWindowControl.getInstance().removePromptsByPromptMessage(PromptMsgCanCallBack);
               if(m_funcData.tip && _flag)
               {
                  _loc1_ = new PromptMsgCanCallBack("最高资源不可替代其他资源进行兑换哦","提示",1);
                  _loc1_.yesLabel = "知道了";
                  PromptWindowControl.getInstance().prompt(_loc1_);
               }
               else
               {
                  Yuandan2015Send.request_eggs_exch(_dataItem.id,_dataItem.exchageCoinArr.length,_readyArr,1);
               }
            };
            _readyArr = m_funcData.getCanExchangeArr(_dataItem.id);
            if(_readyArr == null)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("资源不足");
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
               if(_flag)
               {
                  _str = "高级资源可以代替低级资源哦，您是否要使用下列资源兑换奖励？";
               }
               else
               {
                  _str = "本次兑换将使用下列资源:";
               }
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
         }
         else
         {
            SecretTreasureControl.getInstance().openSecretTearsureCommitPanel(m_uiIndex,m_funcData);
         }
      }
      
      private function onRewardClick(param1:MouseEvent) : void
      {
         var _flag:Boolean;
         var i:int;
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var j:int;
         var _propId:int;
         var _prop:PropBaseData;
         var evt:MouseEvent = param1;
         var realRequest:* = function():void
         {
            var _loc1_:PromptMsgCanCallBack = null;
            PromptWindowControl.getInstance().removePromptsByPromptMessage(PromptMsgCanCallBack);
            if(m_funcData.tip && _flag)
            {
               _loc1_ = new PromptMsgCanCallBack("最高资源不可替代其他资源进行兑换哦","提示",1);
               _loc1_.yesLabel = "知道了";
               PromptWindowControl.getInstance().prompt(_loc1_);
            }
            else
            {
               Yuandan2015Send.request_eggs_exch(_dataItem.id,_dataItem.exchageCoinArr.length,_readyArr);
            }
         };
         var _dataItem:Yuandan2015ConfigDataItem = Yuandan2015ConfigData.getInstance().getItem(m_uiIndex);
         var _readyArr:Array = m_funcData.getCanExchangeArr(_dataItem.id);
         if(_readyArr == null)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("资源不足");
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
            if(_flag)
            {
               _str = "高级资源可以代替低级资源哦，您是否要使用下列资源兑换奖励？";
            }
            else
            {
               _str = "即将兑换奖励";
            }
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
      }
      
      public function update(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc8_:Array = null;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         m_uiIndex = param1;
         m_funcData = SecretTreasureControl.getInstance().funcData;
         var _loc9_:Yuandan2015ConfigDataItem = Yuandan2015ConfigData.getInstance().getItem(param1);
         if(_loc9_)
         {
            m_content.visible = true;
            _loc4_ = 0;
            while(_loc4_ < m_gridCoinVec.length)
            {
               if(_loc9_.showExch.length == 1)
               {
                  m_gridCoinVec[0].x = 27;
                  m_txtgridVec[0].x = 57;
               }
               else
               {
                  m_gridCoinVec[0].x = 14;
                  m_txtgridVec[0].x = 38;
                  m_gridCoinVec[1].x = 52;
                  m_txtgridVec[1].x = 84;
               }
               _loc8_ = _loc9_.showExch;
               if(_loc8_[_loc4_])
               {
                  m_gridCoinVec[_loc4_].addOrUpdateIconByPropId(_loc8_[_loc4_][0]);
                  _loc3_ = Yuandan2015Data.REWARD_ITEM.indexOf(_loc8_[_loc4_][0]);
                  if(m_funcData.coinArr[_loc3_ + 1])
                  {
                     _loc7_ = int(m_funcData.coinArr[_loc3_ + 1]);
                  }
                  else
                  {
                     _loc7_ = 0;
                  }
                  m_txtgridVec[_loc4_].text = _loc8_[_loc4_][1];
                  m_gridCoinVec[_loc4_].visible = true;
                  m_txtgridVec[_loc4_].visible = true;
               }
               else
               {
                  m_gridCoinVec[_loc4_].visible = false;
                  m_txtgridVec[_loc4_].visible = false;
               }
               _loc4_++;
            }
            _loc6_ = 0;
            while(_loc6_ < m_gridVec.length)
            {
               if(_loc9_.propVec.length == 1)
               {
                  m_gridVec[0].x = 42;
               }
               else
               {
                  m_gridVec[0].x = 19;
               }
               if(_loc6_ >= _loc9_.propVec.length)
               {
                  m_gridVec[_loc6_].visible = false;
               }
               else
               {
                  m_gridVec[_loc6_].visible = true;
                  m_gridVec[_loc6_].addOrUpdateIcon(_loc9_.propVec[_loc6_]);
                  _loc2_ = int(_loc9_.getRewardList[0][0]);
                  _loc5_ = int(_loc9_.getRewardList[0][1]);
                  m_gridVec[_loc6_].setForceIconText(_loc5_);
               }
               _loc6_++;
            }
            m_mcExchange.visible = m_funcData.getExchange(_loc9_.id) >= _loc9_.limitExch && _loc9_.limitExch != 0;
            m_tip.tipContent = "限兑：" + m_funcData.getExchange(_loc9_.id) + "/" + _loc9_.limitExch + "次";
            if(m_mcExchange.visible)
            {
            }
         }
         else
         {
            m_content.visible = false;
         }
      }
   }
}

