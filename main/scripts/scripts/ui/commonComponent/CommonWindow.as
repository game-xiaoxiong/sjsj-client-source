package ui.commonComponent
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.utils.getQualifiedClassName;
   import ui.prompt.PromptControl;
   import uiComponent.window.F_window;
   
   public class CommonWindow extends F_window
   {
      
      public static const WHEN_MAINDATA:int = 0;
      
      protected var m_isNeedUpdate:Boolean = false;
      
      protected var resourceName:String = "";
      
      protected var mainViewClass:String = "";
      
      public var className:String;
      
      protected var m_refreshParam:*;
      
      public function CommonWindow(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override public function set isPopUp(param1:Boolean) : void
      {
         super.isPopUp = param1;
         if(m_loadCompleted && param1 && m_isNeedUpdate)
         {
            updateWhenMainDataChange();
         }
      }
      
      protected function abs_addInit() : void
      {
      }
      
      protected function abs_removeInit() : void
      {
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_barType = 2;
         abs_initClassName();
         className = getQualifiedClassName(this);
         var _loc1_:int = className.lastIndexOf(":");
         className = className.substring(_loc1_ + 1);
         if(resourceName == "" && m_resourceList == null)
         {
            PromptControl.getInstance().debugText("未指定resourceList");
            return;
         }
         if(m_resourceList)
         {
            if(resourceName != "")
            {
               m_resourceList.push(resourceName);
            }
         }
         else
         {
            m_resourceList = [resourceName];
         }
      }
      
      protected function abs_initClassName() : void
      {
      }
      
      protected function abs_initChildrenName() : void
      {
      }
      
      override protected function createChildren() : void
      {
         if(!m_mainView)
         {
            m_mainView = Global.g_ResourcesManager.getResForDisObj(mainViewClass) as MovieClip;
         }
         abs_initChildrenName();
         super.createChildren();
         if(m_needShowAfterChildren)
         {
            updateWhenFirstShow();
         }
      }
      
      protected function updateWhenFirstShow() : void
      {
         updateWhenShow();
      }
      
      protected function updateWhenShow() : void
      {
         if(m_isNeedUpdate)
         {
            updateWhenMainDataChange();
         }
         abs_addInit();
      }
      
      override public function hide() : void
      {
         if(isPopUp)
         {
            updateWhenHide();
         }
         super.hide();
      }
      
      protected function updateWhenHide() : void
      {
      }
      
      public function readyToUpdateWhenMainData(... rest) : void
      {
         m_refreshParam = rest;
         trace(className + " 主数据需要刷新...");
         if(m_loadCompleted && isPopUp)
         {
            updateWhenMainDataChange();
         }
         else
         {
            m_isNeedUpdate = true;
         }
      }
      
      protected function updateWhenMainDataChange() : void
      {
         trace(className + " 主数据刷新ing");
         m_isNeedUpdate = false;
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         updateWhenShow();
      }
      
      override protected function windown_mouseDownHandler(param1:MouseEvent) : void
      {
         if(exclusiveType == 1)
         {
            return;
         }
         super.windown_mouseDownHandler(param1);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         abs_removeInit();
      }
   }
}

