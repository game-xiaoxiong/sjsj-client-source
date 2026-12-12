package newFunc.beastWordMap.normalActivity
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import newFunc.beastWordMap.BeastWorldControl;
   import newFunc.beastWordMap.BeastWorldSend;
   import ui.activity.PromptMsgCanCallBack;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import utils.StringUtil;
   
   public class ExchangPanel
   {
      
      private var page:int = 6;
      
      private var exchList:Array;
      
      private var exchBtnList:Vector.<SimpleButton>;
      
      private var mcArr:Array;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int;
      
      private var m_content:MovieClip;
      
      private var m_txtAllNum:TextField;
      
      private var m_alert:Boolean = false;
      
      private var m_Id:int = 18561;
      
      public function ExchangPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc5_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc8_:F_absGrid = null;
         var _loc3_:TextField = null;
         var _loc6_:TextField = null;
         var _loc7_:MovieClip = null;
         var _loc1_:F_itemTip = null;
         var _loc2_:SimpleButton = null;
         exchList = [];
         exchBtnList = new Vector.<SimpleButton>();
         m_txtAllNum = m_content["fla_textAllNum"];
         _loc5_ = 0;
         while(_loc5_ < page)
         {
            _loc4_ = m_content["fla_exchangeItem" + _loc5_];
            _loc8_ = new F_absGrid(0,_loc4_["fla_grid"]);
            _loc3_ = _loc4_["fla_textName"];
            _loc6_ = _loc4_["fla_txtCost"];
            _loc7_ = _loc4_["fla_mcHad"];
            _loc1_ = new F_itemTip(_loc4_["fla_btnExchange"]);
            _loc1_.tipWidth = 100;
            exchList.push([_loc4_,_loc8_,_loc3_,_loc6_,_loc7_,_loc1_]);
            _loc2_ = _loc4_["fla_btnExchange"] as SimpleButton;
            _loc2_.addEventListener("click",onExchang);
            exchBtnList.push(_loc2_);
            _loc5_++;
         }
      }
      
      private function onExchang(param1:MouseEvent) : void
      {
         var _cost:Array;
         var _prop:PropBaseData;
         var _msg:String;
         var _prompt:PromptMsgCanCallBack;
         var evt:MouseEvent = param1;
         var confirmRequestExchange:* = function():void
         {
            BeastWorldSend.requestBeastRankExch(_index + 1);
         };
         var _index:int = exchBtnList.indexOf(SimpleButton(evt.currentTarget));
         var _data:Object = BeastWorldControl.getInstance().getExchangeDataById(_index + 1);
         var _propId:PropBaseData = GameData.g_propList.getProp(m_Id);
         if(!m_alert)
         {
            if(_data)
            {
               _cost = StringUtil.extractStringToArray(_data["RewardList"]);
               _prop = GameData.g_propList.getProp(_cost[0]);
            }
            _msg = "确定用" + _data["Item2Del"] + "个【" + _propId.name + "】兑换" + _cost[1] + "个【" + _prop.name + "】吗？";
            _prompt = new PromptMsgCanCallBack(_msg,"系统提示",4,confirmRequestExchange);
            _prompt.checkLabel = "本次登录不再提示";
            _prompt.checkBoxCallBack = onCheckBoxCallBack;
            PromptWindowControl.getInstance().prompt(_prompt);
         }
         else
         {
            BeastWorldSend.requestBeastRankExch(_index + 1);
         }
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         m_alert = param1;
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      public function update() : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:Object = null;
         var _loc3_:Array = null;
         var _loc7_:PropBaseData = null;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:int = 0;
         m_txtAllNum.text = BeastWorldControl.getInstance().m_propNum;
         _loc4_ = 0;
         while(_loc4_ < page)
         {
            _loc5_ = (m_curPage - 1) * page + _loc4_ + 1;
            _loc1_ = BeastWorldControl.getInstance().getExchangeDataById(_loc5_);
            if(_loc1_)
            {
               exchList[_loc4_][0].visible = true;
               _loc3_ = StringUtil.extractStringToArray(_loc1_["RewardList"]);
               _loc7_ = GameData.g_propList.getProp(_loc3_[0]);
               _loc7_.curHeapNum = _loc3_[1];
               if(_loc3_[2] == 1)
               {
                  _loc7_.quality = 4;
               }
               exchList[_loc4_][1].addOrUpdateIcon(_loc7_);
               exchList[_loc4_][2].text = _loc7_.name;
               _loc6_ = int(_loc1_["Item2Del"]);
               exchList[_loc4_][3].text = _loc6_;
               _loc8_ = BeastWorldControl.getInstance().getExchangeTimes(_loc5_);
               _loc2_ = int(_loc1_["CntLimit"]);
               exchList[_loc4_][5].tipContent = "限兑：" + _loc8_ + "/" + _loc2_ + "次";
               if(BeastWorldControl.getInstance().m_propNum < _loc6_)
               {
                  exchBtnList[_loc4_].filters = F_button.FILTER_GREY_COLOR;
               }
               else
               {
                  exchBtnList[_loc4_].filters = null;
               }
               if(_loc8_ < _loc2_)
               {
                  exchList[_loc4_][4].visible = false;
               }
               else
               {
                  exchList[_loc4_][4].visible = true;
               }
            }
            else
            {
               exchList[_loc4_][0].visible = false;
            }
            _loc4_++;
         }
      }
   }
}

