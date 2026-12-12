package uiComponent.window
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import uiComponent.myInterface.IWindowPage;
   import utils.DisplayTool;
   
   public class WindowPage implements IWindowPage
   {
      
      protected var m_content:MovieClip;
      
      protected var m_index:int;
      
      protected var m_dstIndex:int;
      
      protected var m_container:DisplayObjectContainer;
      
      public var hide:Function;
      
      protected var m_mcVector:Vector.<Object>;
      
      public function WindowPage(param1:MovieClip, param2:int, param3:DisplayObjectContainer = null)
      {
         super();
         this.m_content = param1;
         this.m_index = param2;
         if(Boolean(param3))
         {
            this.m_container = param3;
         }
         else
         {
            this.m_container = param1.parent;
         }
         this.initName();
      }
      
      protected function initName() : void
      {
      }
      
      public function get indexInParent() : int
      {
         if(this.m_container.contains(this.m_content))
         {
            return this.m_container.getChildIndex(this.m_content);
         }
         return 0;
      }
      
      public function set indexInParent(param1:int) : void
      {
         this.m_dstIndex = param1;
      }
      
      public function get index() : int
      {
         return this.m_index;
      }
      
      public function set visible(param1:Boolean) : void
      {
         if(param1)
         {
            if(!this.m_container.contains(this.m_content))
            {
               if(this.m_dstIndex > 0)
               {
                  this.m_container.addChildAt(this.m_content,this.m_dstIndex);
               }
               else
               {
                  this.m_container.addChild(this.m_content);
               }
               this.playAllMovieClips();
            }
         }
         else if(this.m_container.contains(this.m_content))
         {
            this.m_container.removeChild(this.m_content);
            this.stopAllMovieClips();
         }
      }
      
      protected function pushMovingObject(param1:Object) : void
      {
         if(!this.m_mcVector)
         {
            this.m_mcVector = new Vector.<Object>();
         }
         if(param1 is MovieClip || param1 is SimpleButton)
         {
            this.m_mcVector.push(param1);
         }
      }
      
      public function playAllMovieClips() : void
      {
         var _loc1_:Object = null;
         for each(_loc1_ in this.m_mcVector)
         {
            DisplayTool.playMovieClip(_loc1_);
         }
      }
      
      public function stopAllMovieClips() : void
      {
         var _loc1_:Object = null;
         for each(_loc1_ in this.m_mcVector)
         {
            DisplayTool.stopMovieClip(_loc1_);
         }
      }
      
      public function refresh(param1:int) : void
      {
      }
      
      public function addInit() : void
      {
      }
      
      public function removeInit() : void
      {
      }
      
      public function switchToPage() : void
      {
      }
   }
}

