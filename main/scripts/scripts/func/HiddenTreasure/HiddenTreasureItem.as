package func.HiddenTreasure
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import ui.activity.PromptMsgCanCallBack;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   
   public class HiddenTreasureItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcBg:MovieClip;
      
      private var m_txtNums:TextField;
      
      private var m_grid:F_absGrid;
      
      private var m_btnExchange:SimpleButton;
      
      private var filter:Array = [new GlowFilter(16766720,0.4,20,20,6,1,true)];
      
      private const SOULSELECT:Array = [10191,10178,10189];
      
      private var m_soulId:int;
      
      private var m_mcTextBg:MovieClip;
      
      private var canExchange:Boolean = true;
      
      public function HiddenTreasureItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
         m_mcBg = m_content["fla_mcBg"];
         m_mcBg.gotoAndStop(m_index);
         m_mcTextBg = m_content["fla_mcTextBg"];
         m_mcTextBg.visible = false;
         m_txtNums = m_content["fla_txtNum"];
         m_btnExchange = m_content["fla_btnExchange"];
         m_btnExchange.addEventListener("click",onExchange);
         var _loc1_:int = int(SOULSELECT[m_index - 1]);
         m_soulId = _loc1_;
         m_grid = new F_absGrid(0,m_content["fla_grid"]);
         m_grid.addOrUpdateIconByNormalId([_loc1_,1,1]);
      }
      
      private function onExchange(param1:MouseEvent) : void
      {
         var _loc4_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         var _loc3_:PropBaseData = null;
         _loc4_ = null;
         _loc2_ = null;
         _loc4_ = null;
         _loc2_ = null;
         if(canExchange)
         {
            if(HiddenTreasureControl.getInstance().nums < 420)
            {
               _loc4_ = "秘宝碎片数量不足";
               _loc2_ = new PromptMsgCanCallBack(_loc4_,"提示",3,confirmClick1);
               _loc2_.yesLabel = "我知道了";
               PromptWindowControl.getInstance().prompt(_loc2_);
            }
            else
            {
               _loc3_ = GameData.g_propList.getProp(SOULSELECT[m_index - 1]);
               _loc4_ = "确认消耗<font color=\'#FF0000\'>秘宝碎片*420</font>兑换<font color=\'#9900FF\'>" + _loc3_.name + "</font>";
               _loc2_ = new PromptMsgCanCallBack(_loc4_,"提示",2,confirmClick);
               _loc2_.yesLabel = "确定";
               _loc2_.noLabel = "取消";
               PromptWindowControl.getInstance().prompt(_loc2_);
            }
         }
         else
         {
            _loc4_ = "该武魂仅限兑换1次";
            _loc2_ = new PromptMsgCanCallBack(_loc4_,"提示",3,confirmClick1);
            _loc2_.yesLabel = "我知道了";
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
      }
      
      private function confirmClick() : void
      {
         HiddenTreasureSend.requestExchange(m_soulId);
      }
      
      private function confirmClick1() : void
      {
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(HiddenTreasureControl.getInstance().nums < 420)
         {
            m_btnExchange.filters = F_button.FILTER_GREY_COLOR;
            m_txtNums.htmlText = "<font color = \'#FF0000\'>" + HiddenTreasureControl.getInstance().nums + "</font>/420";
         }
         else
         {
            m_btnExchange.filters = null;
            m_txtNums.htmlText = "<font color = \'#009900\'>" + HiddenTreasureControl.getInstance().nums + "</font>/420";
         }
         var _loc2_:Array = HiddenTreasureControl.getInstance().exchangeList;
         if(_loc2_)
         {
            _loc1_ = 0;
            while(_loc1_ < _loc2_.length)
            {
               if(_loc2_[_loc1_] == m_soulId)
               {
                  m_btnExchange.filters = F_button.FILTER_GREY_COLOR;
                  canExchange = false;
               }
               _loc1_++;
            }
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         this.clickOn();
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         this.clickOff();
      }
      
      private function clickOn() : void
      {
         m_mcBg.filters = filter;
      }
      
      private function clickOff() : void
      {
         m_mcBg.filters = null;
      }
   }
}

