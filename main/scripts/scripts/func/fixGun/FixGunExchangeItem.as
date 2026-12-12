package func.fixGun
{
   import control.MoneyControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.driveYearBeast.DriveYearBeastControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   
   public class FixGunExchangeItem
   {
      
      private var m_gridCost:F_absGrid;
      
      private var m_txtCost:F_label;
      
      private var m_btnExchange:F_button;
      
      private var m_txtLimit:F_label;
      
      private var m_gridRewardArr:Array;
      
      private var m_content:MovieClip;
      
      private var m_exchangeId:int;
      
      private var m_index:int;
      
      private var msg:String;
      
      public var tipNum:int;
      
      private var m_costArr:Array;
      
      private var m_reward:Array;
      
      private var m_nowNum:int;
      
      private var m_rewardArr:Array;
      
      private var m_limit:int;
      
      private var m_limitAll:int;
      
      private var m_quality:int;
      
      private const REWARDCount:int = 1;
      
      public function FixGunExchangeItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_gridCost = new F_absGrid(0,m_content["fla_mcCost"] as MovieClip);
         m_txtCost = new F_label(m_content["fla_txtCost"] as TextField);
         m_gridRewardArr = [];
         _loc1_ = 1;
         while(_loc1_ <= 1)
         {
            m_gridRewardArr.push(new F_absGrid(_loc1_,m_content["fla_mcReward" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_btnExchange = new F_button(m_content["fla_btnExchange"] as SimpleButton);
         m_btnExchange.addEventListener("click",onExchange);
         m_txtLimit = new F_label(m_content["fla_txtLimit"] as TextField);
      }
      
      private function onExchange(param1:MouseEvent) : void
      {
         FixGunControl.getInstance().openExchangeFixGunPanel(m_exchangeId,m_nowNum,m_costArr,m_rewardArr,m_limit,m_limitAll,m_quality);
      }
      
      private function onOk() : void
      {
         FixGunControl.getInstance().openExchangeFixGunPanel(m_exchangeId,m_nowNum,m_costArr,m_rewardArr,m_limit,m_limitAll,m_quality);
      }
      
      public function update(param1:Object, param2:int, param3:int, param4:Array, param5:Array, param6:int = 0) : void
      {
         var _loc10_:int = 0;
         var _loc9_:int = 0;
         var _loc11_:F_absGrid = null;
         var _loc14_:Array = null;
         var _loc13_:Array = null;
         var _loc7_:PropBaseData = null;
         if(!param1)
         {
            m_content.visible = false;
            return;
         }
         m_index = param2;
         m_content.visible = true;
         msg = "你确定兑换";
         m_exchangeId = int(param1["ExchangeId"]);
         m_gridCost.addOrUpdateIconByPropId(param4[0]);
         m_costArr = StringUtil.extractStringToNumberInArray(param1["Cost"]);
         m_reward = param5;
         m_nowNum = 0;
         var _loc8_:Array = DriveYearBeastControl.getInstance().m_materialList;
         _loc10_ = 0;
         while(_loc10_ < _loc8_.length)
         {
            if(m_costArr[0][0] == _loc8_[_loc10_][0])
            {
               m_nowNum = _loc8_[_loc10_][1];
            }
            _loc10_++;
         }
         if(m_nowNum < param4[1])
         {
            m_txtCost.htmlText = "(<font color=\'#FF0000\'>" + m_nowNum + "</font>/" + param4[1] + ")";
            m_btnExchange.enabled = false;
         }
         else
         {
            m_txtCost.htmlText = "(<font color=\'#45AE69\'>" + m_nowNum + "</font>/" + param4[1] + ")";
            m_btnExchange.enabled = true;
         }
         if(m_nowNum < param4[1])
         {
            m_btnExchange.addGrey(true);
         }
         else
         {
            m_btnExchange.addGrey(false);
         }
         if(param4[0] == 83)
         {
            param6 = int(StringUtil.cutStr(MoneyControl.getInstance().tael.toString(),20));
            if(param6 < param4[1])
            {
               m_txtCost.htmlText = "(<font color=\'#FF0000\'>" + StringUtil.cutStr(MoneyControl.getInstance().tael.toString(),20) + "</font>/" + param4[1] + ")";
               m_btnExchange.enabled = false;
            }
            else
            {
               m_txtCost.htmlText = "(<font color=\'#45AE69\'>" + StringUtil.cutStr(MoneyControl.getInstance().tael.toString(),20) + "</font>/" + param4[1] + ")";
               m_btnExchange.enabled = true;
            }
         }
         _loc9_ = 0;
         while(_loc9_ < 1)
         {
            _loc11_ = m_gridRewardArr[_loc9_];
            m_rewardArr = _loc14_ = StringUtil.extractStringToNumberInArray(param1["RewardList"]);
            _loc13_ = _loc14_[_loc9_];
            if(_loc13_)
            {
               _loc11_.visible = true;
               _loc7_ = GameData.g_propList.getProp(_loc13_[0]);
               _loc7_.curHeapNum = _loc13_[1];
               msg += _loc7_.name;
               if(_loc14_.length == 2 && _loc9_ == 0)
               {
                  msg += "和";
               }
               if(_loc13_.length > 2)
               {
                  if(_loc13_[2] == 1)
                  {
                     _loc7_.quality = 4;
                     m_quality = 4;
                  }
                  else
                  {
                     _loc7_.quality = 3;
                     m_quality = 3;
                  }
               }
               else
               {
                  m_quality = _loc7_.quality;
               }
               if(_loc7_.ItemKind2 == 211)
               {
                  _loc7_.quality = 5;
                  m_quality = 5;
               }
               _loc11_.addOrUpdateIcon(_loc7_);
            }
            else
            {
               _loc11_.visible = false;
            }
            _loc9_++;
         }
         msg += "吗？";
         var _loc12_:int = int(param1["Limit"]);
         m_limit = param3;
         m_limitAll = _loc12_;
         if(_loc12_)
         {
            if(m_limit == _loc12_)
            {
               m_btnExchange.enabled = false;
            }
            m_txtLimit.htmlText = "限兑: " + m_limit + "/" + _loc12_;
            m_txtLimit.visible = true;
         }
         else
         {
            m_txtLimit.visible = false;
         }
      }
   }
}

