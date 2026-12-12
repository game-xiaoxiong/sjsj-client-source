package func.kingdom.childFunc
{
   import cfg.Global;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryModule;
   import uiComponent.myInterface.AbsChildFunction;
   import utils.CommonUtils;
   import utils.DisplayObjectUtils;
   
   public class KingdomWorldAttack extends AbsChildFunction
   {
      
      private static const EGG_ARRA:Array = ["混乱中，你踹了对方将领一脚","你放了一箭，不小心射到了己方士兵的屁股","“城主大人！求你别在这里瞎逛了”","敌方将领：“这座城池很快就要被我承包了”"];
      
      private var m_mcContent:MovieClip;
      
      private var m_txtCountDown:TextField;
      
      private var m_isPlaying:Boolean = false;
      
      public function KingdomWorldAttack()
      {
         super();
      }
      
      override public function get resourceArr() : Array
      {
         return ["KingdomStuff"];
      }
      
      override public function update(param1:Object) : void
      {
      }
      
      override public function createChildren(param1:DisplayObjectContainer) : void
      {
         m_mcContent = Global.g_ResourcesManager.getResForDisObj("KingdomStuff_Animation_WorldAttack") as MovieClip;
         if(m_mcContent)
         {
            m_mcContent.x = 690;
            m_mcContent.y = 334;
            (param1 as MovieClip).addChild(m_mcContent);
            m_mcContent.buttonMode = true;
            m_mcContent.visible = false;
            DisplayObjectUtils.stopMovieClip(m_mcContent);
            m_mcContent.addEventListener("click",onClick);
            m_txtCountDown = m_mcContent["fla_txtCountDown"];
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:int = CommonUtils.getRandomInRange(0,EGG_ARRA.length - 1);
         PromptControl.getInstance().autoDestroyTextAtMousePosition(EGG_ARRA[_loc2_]);
      }
      
      public function playAnimation() : void
      {
         if(m_isPlaying == false && m_mcContent)
         {
            m_isPlaying = true;
            m_mcContent.visible = true;
            DisplayObjectUtils.playMovieClip(m_mcContent);
            NewStoryModule.getInstance().startStory(500039);
         }
      }
      
      public function updateTime(param1:int) : void
      {
         if(m_mcContent)
         {
            m_txtCountDown.text = "还剩" + param1 + "秒";
         }
      }
      
      public function stopAnimation() : void
      {
         if(m_isPlaying == true && m_mcContent)
         {
            m_isPlaying = false;
            m_mcContent.visible = false;
            DisplayObjectUtils.stopMovieClip(m_mcContent);
         }
      }
   }
}

