package func.fixGun
{
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.StringUtil;
   
   public class FixGunExchangePanel
   {
      
      private var page:int = 6;
      
      private var page1:int = 16;
      
      private var m_content:MovieClip;
      
      private var exchArr:Vector.<FixGunExchangeItem>;
      
      private var m_btnExchange:F_button;
      
      private var mcArr:Array;
      
      private var selectId:int;
      
      private var m_curPage:int;
      
      private var m_maxPage:int;
      
      private var m_btnPageUp:SimpleButton;
      
      private var m_btnPageDown:SimpleButton;
      
      private var m_textPage:F_label;
      
      private var _id:int;
      
      public function FixGunExchangePanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:Array = null;
         var _loc2_:MovieClip = null;
         var _loc5_:MovieClip = null;
         var _loc7_:MovieClip = null;
         var _loc1_:F_label = null;
         exchArr = new Vector.<FixGunExchangeItem>();
         _loc3_ = 0;
         while(_loc3_ < page)
         {
            exchArr.push(new FixGunExchangeItem(m_content["fla_fixGunExchangeItem" + _loc3_] as MovieClip));
            _loc3_++;
         }
         mcArr = [];
         _loc4_ = 1;
         while(_loc4_ <= page1)
         {
            _loc6_ = [];
            _loc2_ = m_content["fla_mc" + _loc4_];
            _loc2_.addEventListener("click",onSelect);
            _loc5_ = m_content["fla_mc" + _loc4_]["fla_mcFragments"];
            _loc7_ = m_content["fla_mc" + _loc4_]["fla_mcSelectEff"];
            _loc1_ = new F_label(m_content["fla_mc" + _loc4_]["fla_textNum"]);
            _loc6_.push(_loc2_,_loc5_,_loc7_,_loc1_);
            mcArr.push(_loc6_);
            _loc4_++;
         }
         m_btnExchange = new F_button(m_content["fla_btnExchange"] as SimpleButton);
         m_btnExchange.addEventListener("click",onExchange);
         m_btnPageUp = m_content["fla_btnPrePage"] as SimpleButton;
         m_btnPageDown = m_content["fla_btnNextPage"] as SimpleButton;
         m_textPage = new F_label(m_content["fla_textPageNum"] as TextField);
         m_btnPageUp.addEventListener("click",onPageUp);
         m_btnPageDown.addEventListener("click",onPageDown);
         m_curPage = 1;
         update();
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            updateExchange();
         }
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            updateExchange();
         }
      }
      
      private function onExchange(param1:MouseEvent) : void
      {
         var _loc2_:PromptMsgCanCallBack = null;
         if(selectId == 0)
         {
            PromptControl.getInstance().autoDestroyText("未选中图纸碎片");
            return;
         }
         _id = FixGunControl.paperIdArr[selectId - 1];
         var _loc3_:int = FixGunControl.getInstance().getFragmentTimes(_id);
         if(_loc3_ > 1)
         {
            onOk();
         }
         else
         {
            _loc3_ = 1;
            if(_loc3_)
            {
               _loc2_ = new PromptMsgCanCallBack("该图纸只有一张是否转化","提示",2,onOk);
               _loc2_.yesLabel = "转化";
               _loc2_.noLabel = "取消";
               PromptWindowControl.getInstance().prompt(_loc2_);
            }
            else
            {
               PromptControl.getInstance().autoDestroyText("该图纸碎片数量不足");
            }
         }
      }
      
      private function onOk() : void
      {
         FixGunSend.requestFixGunRemainingSoul(_id);
      }
      
      private function onSelect(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         _loc3_ = 0;
         while(_loc3_ < page1)
         {
            if(mcArr[_loc3_][0] == _loc2_)
            {
               mcArr[_loc3_][2].visible = true;
               selectId = 1 + _loc3_;
            }
            else
            {
               mcArr[_loc3_][2].visible = false;
            }
            _loc3_++;
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         selectId = 0;
         _loc1_ = 0;
         while(_loc1_ < page1)
         {
            mcArr[_loc1_][1].gotoAndStop(_loc1_ + 1);
            mcArr[_loc1_][2].visible = false;
            _loc2_ = FixGunControl.getInstance().getFragmentTimes(FixGunControl.paperIdArr[_loc1_]);
            mcArr[_loc1_][3].text = _loc2_;
            if(_loc2_ > 0)
            {
               mcArr[_loc1_][1].buttonMode = true;
               mcArr[_loc1_][1].filters = null;
            }
            else
            {
               mcArr[_loc1_][1].buttonMode = false;
               mcArr[_loc1_][1].filters = ColorTool.FILTER_GREY_COLOR;
            }
            _loc1_++;
         }
         updateExchange();
      }
      
      public function updateExchange() : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:Object = null;
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         _loc4_ = 0;
         while(_loc4_ < page)
         {
            exchArr[_loc4_].tipNum = 5;
            _loc5_ = (m_curPage - 1) * page + _loc4_ + 1;
            _loc1_ = FixGunControl.getInstance().getExchangeDataById(_loc5_);
            if(_loc1_)
            {
               _loc2_ = FixGunControl.getInstance().getExchangeTimes(_loc5_);
               _loc3_ = StringUtil.extractStringToArray(_loc1_["Cost"]);
            }
            exchArr[_loc4_].update(_loc1_,_loc5_,_loc2_,_loc3_,0);
            _loc4_++;
         }
         m_maxPage = (FixGunControl.getInstance().getExchangeDataLength() + page - 1) / page;
         if(m_maxPage <= 0)
         {
            m_maxPage = 1;
         }
         if(m_curPage > m_maxPage)
         {
            m_curPage = m_maxPage;
         }
         m_textPage.text = m_curPage + "/" + m_maxPage;
      }
   }
}

