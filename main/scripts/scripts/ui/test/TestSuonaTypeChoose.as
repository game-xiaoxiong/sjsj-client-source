package ui.test
{
   import control.test.TestSuonaControl;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class TestSuonaTypeChoose
   {
      
      private var m_content:MovieClip;
      
      private var m_choiceArr:Array;
      
      public function TestSuonaTypeChoose(param1:MovieClip)
      {
         var _loc2_:int = 0;
         super();
         m_content = param1;
         m_choiceArr = [];
         _loc2_ = 0;
         while(_loc2_ < 7)
         {
            m_choiceArr[_loc2_] = this.m_content["fla_mcTypeChoice" + (_loc2_ + 1)];
            (m_choiceArr[_loc2_] as MovieClip).mouseChildren = false;
            ((m_choiceArr[_loc2_] as MovieClip).fla_txtTypeText as TextField).text = TextContentItem.typeArr[_loc2_];
            (m_choiceArr[_loc2_] as MovieClip).addEventListener("click",onClickItem);
            _loc2_++;
         }
      }
      
      private function onClickItem(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 7)
         {
            if(param1.target == this.m_choiceArr[_loc2_])
            {
               TestSuonaControl.getInstance().onChooseType(_loc2_ + 1);
               return;
            }
            _loc2_++;
         }
         throw new Error("没有点到项目");
      }
      
      public function setPosition(param1:Number, param2:Number) : void
      {
         this.m_content.x = param1;
         this.m_content.y = param2;
      }
      
      public function addToParent(param1:DisplayObjectContainer) : void
      {
         if(this.m_content.parent)
         {
            if(this.m_content.parent == param1)
            {
               return;
            }
            this.m_content.parent.removeChild(this.m_content);
         }
         param1.addChild(this.m_content);
      }
      
      public function clear() : void
      {
         if(this.m_content.parent)
         {
            this.m_content.parent.removeChild(this.m_content);
         }
      }
   }
}

