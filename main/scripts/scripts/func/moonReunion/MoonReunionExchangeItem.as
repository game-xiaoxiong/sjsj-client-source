package func.moonReunion
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   
   public class MoonReunionExchangeItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_gridCost:F_absGrid;
      
      private var m_txtCost:F_label;
      
      private var m_btnExchange:F_button;
      
      private var m_txtLimit:F_label;
      
      private var m_gridRewardArr:Array;
      
      private var msg:String;
      
      public var tipNum:int;
      
      private var m_exchangeId:int;
      
      private var m_costArr:Array;
      
      private var m_reward:Array;
      
      private var m_nowNum:int;
      
      private var m_rewardArr:Array;
      
      private var m_limit:int;
      
      private var m_limitAll:int;
      
      public function MoonReunionExchangeItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_gridCost = new F_absGrid(0,m_content["fla_mcCost"] as MovieClip);
         m_txtCost = new F_label(m_content["fla_txtCost"] as TextField);
         m_gridRewardArr = [];
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_gridRewardArr.push(new F_absGrid(_loc1_,m_content["fla_mcReward" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_btnExchange = new F_button(m_content["fla_btnExchange"] as SimpleButton);
         m_btnExchange.addEventListener("click",onExchange);
         m_txtLimit = new F_label(m_content["fla_txtLimit"] as TextField);
         m_txtLimit.x = 155;
      }
      
      private function onExchange(param1:MouseEvent) : void
      {
         MoonReunionControl.getInstance().openMoonReunionPanel(m_exchangeId,m_nowNum,m_costArr,m_rewardArr,m_limit,m_limitAll);
      }
      
      private function onOk() : void
      {
         MoonReunionControl.getInstance().openMoonReunionPanel(m_exchangeId,m_nowNum,m_costArr,m_rewardArr,m_limit,m_limitAll);
      }
      
      public function update(param1:Object, param2:int, param3:Array, param4:Array) : void
      {
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc11_:F_absGrid = null;
         var _loc14_:Array = null;
         var _loc13_:Array = null;
         var _loc6_:PropBaseData = null;
         var _loc10_:int = 0;
         if(!param1)
         {
            m_content.visible = false;
            return;
         }
         m_index = param2;
         m_content.visible = true;
         msg = "你确定兑换";
         m_exchangeId = int(param1["ExchangeId"]);
         m_gridCost.addOrUpdateIconByPropId(param3[0]);
         m_costArr = StringUtil.extractStringToNumberInArray(param1["Cost"]);
         m_reward = param4;
         m_nowNum = 0;
         var _loc7_:Array = MoonReunionControl.getInstance().m_materialList;
         if(_loc7_.length != null)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc7_.length)
            {
               if(_loc7_[_loc8_][0] == param3[0])
               {
                  m_nowNum = _loc7_[_loc8_][1];
               }
               _loc8_++;
            }
         }
         if(m_nowNum < int(param3[1]))
         {
            m_txtCost.htmlText = "(<font color=\'#FF0000\'>" + m_nowNum + "</font>/" + param3[1] + ")";
            m_btnExchange.enabled = false;
         }
         else
         {
            m_txtCost.htmlText = "(<font color=\'#45AE69\'>" + m_nowNum + "</font>/" + param3[1] + ")";
            m_btnExchange.enabled = true;
         }
         _loc9_ = 0;
         while(_loc9_ < 2)
         {
            _loc11_ = m_gridRewardArr[_loc9_];
            m_rewardArr = _loc14_ = StringUtil.extractStringToNumberInArray(param1["RewardList"]);
            _loc13_ = _loc14_[_loc9_];
            if(_loc13_)
            {
               _loc11_.visible = true;
               _loc6_ = GameData.g_propList.getProp(_loc13_[0]);
               _loc6_.curHeapNum = _loc13_[1];
               msg += _loc6_.name;
               if(_loc14_.length == 2 && _loc9_ == 0)
               {
                  msg += "和";
               }
               if(_loc13_.length > 2)
               {
                  if(_loc13_[2] == 1)
                  {
                     _loc6_.quality = 4;
                  }
                  else
                  {
                     _loc6_.quality = 3;
                  }
               }
               if(_loc6_.ItemKind2 == 211)
               {
                  _loc6_.quality = 5;
               }
               _loc11_.addOrUpdateIcon(_loc6_);
            }
            else
            {
               _loc11_.visible = false;
            }
            _loc9_++;
         }
         msg += "吗？";
         var _loc12_:int = int(param1["Limit"]);
         var _loc5_:Array = MoonReunionControl.getInstance().m_exchList;
         if(_loc5_ != null)
         {
            _loc10_ = 0;
            while(_loc10_ < _loc5_.length)
            {
               if(_loc5_[_loc10_][0] == m_exchangeId)
               {
                  m_limit = _loc5_[_loc10_][1];
               }
               _loc10_++;
            }
         }
         m_limitAll = _loc12_;
         if(_loc12_)
         {
            if(m_limit == _loc12_)
            {
               m_btnExchange.enabled = false;
            }
            m_txtLimit.htmlText = "限兑:" + m_limit + "/" + _loc12_;
            m_txtLimit.visible = true;
         }
         else
         {
            m_txtLimit.visible = false;
         }
      }
   }
}

