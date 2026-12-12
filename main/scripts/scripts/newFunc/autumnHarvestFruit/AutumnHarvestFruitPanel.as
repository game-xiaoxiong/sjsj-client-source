package newFunc.autumnHarvestFruit
{
   import cookie.CacheData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import ui.story.NewStoryModule;
   import uiComponent.tip.F_itemTip;
   
   public class AutumnHarvestFruitPanel extends CommonWindow
   {
      
      private var m_btnExch:SimpleButton;
      
      private var stateList:Array;
      
      private var btnList:Array;
      
      private var m_help:F_itemTip;
      
      private var NewStoryArr:Array = [300301,300311,300321,300331,300341];
      
      private var m_ItemVec:Vector.<AutumnHarvestFriutItem>;
      
      public function AutumnHarvestFruitPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         stateList = [];
         btnList = [];
         this.m_ItemVec = new Vector.<AutumnHarvestFriutItem>();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            this.m_ItemVec.push(new AutumnHarvestFriutItem(m_mainView["fla_mcItem" + _loc1_] as MovieClip,_loc1_ + 1));
            _loc1_++;
         }
         m_btnExch = m_mainView["fla_btnExch"];
         m_btnExch.addEventListener("click",onExch);
      }
      
      private function onExch(param1:MouseEvent) : void
      {
         AutumnHarvestFruitControl.getInstance().openExchPanel();
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var evt:MouseEvent = param1;
         var onNewStory:* = function():void
         {
            AutumnHarvestFruitControl.getInstance().openItemPanel();
         };
         var _index:int = btnList.indexOf(evt.currentTarget);
         AutumnHarvestFruitControl.m_type = _index + 1;
         if(checkShow(NewStoryArr[_index]))
         {
            NewStoryModule.getInstance().startStory(NewStoryArr[_index],onNewStory);
            CacheData.getInstance().setCacheNewStory("NEWSTORYARRAY",NewStoryArr[_index]);
         }
         else
         {
            AutumnHarvestFruitControl.getInstance().openItemPanel();
         }
      }
      
      private function checkShow(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:Array = CacheData.getInstance().getCacheNewStory("NEWSTORYARRAY");
         if(_loc3_)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc3_.length)
            {
               if(_loc3_[_loc2_] == param1)
               {
                  return false;
               }
               _loc2_++;
            }
         }
         return true;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "AutumnHarvestFruit";
         mainViewClass = "AutumnHarvestFruitPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_ItemVec[_loc1_].update();
            _loc1_++;
         }
      }
   }
}

