package func.kingdom.childFunc
{
   import cfg.Global;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import func.kingdom.other.OtherKingdomData;
   import uiComponent.myInterface.AbsChildFunction;
   
   public class KingdomStuffItem extends AbsChildFunction
   {
      
      protected var m_content:MovieClip;
      
      protected var m_curData:OtherKingdomData;
      
      protected var m_resourceName:String;
      
      protected var m_mainViewClassName:String;
      
      public function KingdomStuffItem()
      {
         abs_initClassName();
         super();
      }
      
      protected function abs_initClassName() : void
      {
      }
      
      protected function abs_initChildrenName() : void
      {
      }
      
      protected function abs_update() : void
      {
      }
      
      override public function get resourceArr() : Array
      {
         return [m_resourceName];
      }
      
      override public function update(param1:Object) : void
      {
         if(m_content == null)
         {
            return;
         }
         m_curData = param1 as OtherKingdomData;
         abs_update();
      }
      
      override public function createChildren(param1:DisplayObjectContainer) : void
      {
         m_content = Global.g_ResourcesManager.getResForDisObj(m_mainViewClassName) as MovieClip;
         if(m_content)
         {
            (param1 as MovieClip).addChild(m_content);
            abs_initChildrenName();
         }
      }
   }
}

