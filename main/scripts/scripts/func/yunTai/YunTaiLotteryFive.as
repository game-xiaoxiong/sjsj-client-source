package func.yunTai
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.utils.setTimeout;
   import ui.commonComponent.CommonWindow;
   
   public class YunTaiLotteryFive extends CommonWindow
   {
      
      private var size:int = 5;
      
      private var m_btnClosePanel:SimpleButton;
      
      private var m_cardList:Vector.<YTLotteryItem>;
      
      private var m_resurceName:String = "";
      
      private var m_mainViewClass:String = "";
      
      private var m_list:Array;
      
      public function YunTaiLotteryFive()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_cardList = new Vector.<YTLotteryItem>();
         _loc1_ = 0;
         while(_loc1_ < size)
         {
            m_cardList.push(new YTLotteryItem(m_mainView["fla_mcLotteryItem" + _loc1_] as MovieClip,_loc1_ + 1));
            _loc1_++;
         }
         m_btnClosePanel = m_mainView["fla_btnClosePanel"];
         m_btnClosePanel.addEventListener("click",onHide);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
         this.clearAnimation();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
      
      private function onHide(param1:MouseEvent) : void
      {
         super.hide();
         this.clearAnimation();
      }
      
      public function update() : void
      {
         var i:int;
         if(!m_mainView)
         {
            return;
         }
         this.clearAnimation();
         if(m_list != null)
         {
            i = 0;
            while(i < m_list.length)
            {
               m_cardList[i].setCardPosition(m_list.length);
               m_cardList[i].update(m_list[i]);
               i = i + 1;
            }
            setTimeout(function():void
            {
               updateButton(true);
            },1400);
         }
      }
      
      public function clearAnimation() : void
      {
         var _loc1_:int = 0;
         updateButton(false);
         _loc1_ = 0;
         while(_loc1_ < size)
         {
            m_cardList[_loc1_].resetData();
            _loc1_++;
         }
      }
      
      private function updateButton(param1:Boolean) : void
      {
         m_btnClosePanel.visible = param1;
      }
      
      public function setData(param1:Array) : void
      {
         this.m_list = param1;
         this.update();
      }
      
      public function setResource(param1:String, param2:String, param3:int) : void
      {
         resourceName = param1;
         mainViewClass = param2;
         size = param3;
      }
   }
}

