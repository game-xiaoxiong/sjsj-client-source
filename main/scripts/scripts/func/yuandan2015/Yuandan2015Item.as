package func.yuandan2015
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class Yuandan2015Item extends CommonSubUI
   {
      
      private var m_gridCoinVec:Vector.<F_absGrid>;
      
      private var m_btnReward:SimpleButton;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_mcExchange:MovieClip;
      
      private var m_funcData:Yuandan2015Data;
      
      public var m_group:int = 1;
      
      public function Yuandan2015Item(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_mcExchange = m_content["fla_mcExchanged"];
         m_mcExchange.mouseChildren = false;
         m_mcExchange.mouseEnabled = false;
         m_mcExchange.visible = false;
         m_gridCoinVec = new Vector.<F_absGrid>();
         m_btnReward = m_content["fla_btnReward"];
         m_btnReward.addEventListener("click",onRewardClick);
         m_gridVec = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_gridVec.push(new F_absGrid(0,m_content["fla_grid" + _loc1_]));
            _loc1_++;
         }
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            m_gridCoinVec.push(new F_absGrid(0,m_content["fla_mcKeng" + _loc2_]));
            _loc2_++;
         }
         m_funcData = Yuandan2015Panel.getInstance().funcData;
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
            Yuandan2015Send.request_eggs_exch(_dataItem.id,4,_readyArr);
         };
         var _dataItem:Yuandan2015ConfigDataItem = Yuandan2015ConfigData.getInstance().getItem(m_uiIndex + (this.m_group - 1) * 5);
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
               _propId = int(Yuandan2015Data.COIN_ITEM[_readyArr[j] - 1]);
               _prop = GameData.g_propList.getProp(_propId);
               _prompt.pustProp(_prop);
               j = j + 1;
            }
            PromptWindowControl.getInstance().prompt(_prompt);
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      override public function abs_update() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         super.abs_update();
         var _loc3_:Yuandan2015ConfigDataItem = Yuandan2015ConfigData.getInstance().getItem(m_uiIndex + (this.m_group - 1) * 5);
         if(_loc3_)
         {
            _loc1_ = 0;
            while(_loc1_ < m_gridCoinVec.length)
            {
               m_gridCoinVec[_loc1_].addOrUpdateIconByPropId(Yuandan2015Data.COIN_ITEM[_loc3_.exchageCoinArr[_loc1_] - 1]);
               _loc1_++;
            }
            _loc2_ = 0;
            while(_loc2_ < m_gridVec.length)
            {
               if(_loc2_ >= _loc3_.propVec.length)
               {
                  m_gridVec[_loc2_].visible = false;
               }
               else
               {
                  m_gridVec[_loc2_].visible = true;
                  m_gridVec[_loc2_].addOrUpdateIcon(_loc3_.propVec[_loc2_]);
               }
               _loc2_++;
            }
            m_mcExchange.visible = m_funcData.getExchange(_loc3_.id) >= _loc3_.limitExch && _loc3_.limitExch != 0;
            m_btnReward.filters = null;
            if(m_mcExchange.visible)
            {
               m_btnReward.filters = ColorTool.FILTER_GREY_COLOR;
            }
         }
      }
   }
}

