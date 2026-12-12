package func.driveYearBeast
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.fixGun.FixGunExchangeItem;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   
   public class DriveYearBeastExchangePanel
   {
      
      private var page:int = 10;
      
      private var exchArr:Vector.<FixGunExchangeItem>;
      
      private var m_btnExchange:F_button;
      
      private var mcArr:Array;
      
      private var selectId:int;
      
      private var m_curPage:int;
      
      private var m_maxPage:int;
      
      private var m_btnPageUp:SimpleButton;
      
      private var m_btnPageDown:SimpleButton;
      
      private var m_textPage:F_label;
      
      private var m_content:MovieClip;
      
      public function DriveYearBeastExchangePanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         exchArr = new Vector.<FixGunExchangeItem>();
         _loc1_ = 0;
         while(_loc1_ < page)
         {
            exchArr.push(new FixGunExchangeItem(m_content["fla_exchangeItem" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_btnPageUp = m_content["fla_mcPage"]["fla_btnPrePage"] as SimpleButton;
         m_btnPageDown = m_content["fla_mcPage"]["fla_btnNextPage"] as SimpleButton;
         m_textPage = new F_label(m_content["fla_mcPage"]["fla_textPageNum"] as TextField);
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
            update();
         }
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            update();
         }
      }
      
      public function setVisible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      public function updateView() : void
      {
         update();
      }
      
      public function update() : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc1_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc2_:Array = null;
         var _loc7_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < page)
         {
            _loc6_ = (m_curPage - 1) * page + _loc5_ + 1;
            _loc1_ = DriveYearBeastControl.getInstance().getExchangeDataById(_loc6_);
            if(_loc1_)
            {
               _loc3_ = DriveYearBeastControl.getInstance().getExchangeTimes(_loc6_);
               _loc4_ = StringUtil.extractStringToArray(_loc1_["Cost"]);
               _loc2_ = StringUtil.extractStringToArray(_loc1_["RewardList"]);
               _loc7_ = DriveYearBeastControl.getInstance().getResNum(_loc4_[0]);
            }
            exchArr[_loc5_].update(_loc1_,_loc6_,_loc3_,_loc4_,_loc2_,_loc7_);
            _loc5_++;
         }
         m_maxPage = (DriveYearBeastControl.getInstance().getExchangeDataLength() + page - 1) / page;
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

