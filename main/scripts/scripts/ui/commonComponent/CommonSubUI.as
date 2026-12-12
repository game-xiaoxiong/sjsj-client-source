package ui.commonComponent
{
   import cfg.Global;
   import control.load.IProxyMsg;
   import control.load.IResetResource;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   import ui.prompt.PromptControl;
   import wx.core.UIComponent;
   
   public class CommonSubUI extends EventDispatcher implements IResetResource
   {
      
      protected var m_content:DisplayObjectContainer;
      
      protected var m_uiIndex:int;
      
      protected var m_x:Number;
      
      protected var m_y:Number;
      
      protected var m_parentPanel:UIComponent;
      
      protected var m_visible:Boolean;
      
      protected var m_isLoadSelf:Boolean = false;
      
      protected var m_className:String;
      
      protected var m_resourceName:String;
      
      protected var m_tempParamValueDic:Dictionary;
      
      protected var m_isReady:Boolean = false;
      
      protected var m_cfgIndex:int;
      
      private var m_resetAbsUpdate:Function;
      
      private var m_isNeedUpdate:Boolean = false;
      
      public function CommonSubUI(param1:DisplayObjectContainer, param2:UIComponent, param3:int = 0)
      {
         super();
         m_content = param1;
         m_uiIndex = param3;
         m_parentPanel = param2;
         if(m_content)
         {
            m_isReady = true;
            m_isLoadSelf = false;
            abs_initChildrenName();
         }
         else
         {
            m_isReady = false;
            m_isLoadSelf = true;
            abs_initClassName();
         }
         m_tempParamValueDic = new Dictionary();
      }
      
      public function get uiIndex() : int
      {
         return m_uiIndex;
      }
      
      public function set resetAbsUpdate(param1:Function) : void
      {
         m_resetAbsUpdate = param1;
      }
      
      public function get cfgIndex() : int
      {
         return m_cfgIndex;
      }
      
      public function set cfgIndex(param1:int) : void
      {
         m_cfgIndex = param1;
      }
      
      public function startLoad() : void
      {
         if(m_isReady)
         {
            dispatchEvent(new Event("complete"));
         }
         else if(m_resourceName)
         {
            Global.g_ResourcesManager.loadingSwf(m_resourceName,this);
         }
      }
      
      public function setter(param1:String, param2:Object) : void
      {
         if(m_content)
         {
            if(m_content.hasOwnProperty(param1))
            {
               m_content[param1] = param2;
            }
            else
            {
               PromptControl.getInstance().debugText("没有属性" + param1,1);
            }
         }
         else
         {
            m_tempParamValueDic[param1] = param2;
         }
      }
      
      protected function abs_initClassName() : void
      {
      }
      
      public function get isLoadSelf() : Boolean
      {
         return m_isLoadSelf;
      }
      
      public function set isLoadSelf(param1:Boolean) : void
      {
         m_isLoadSelf = param1;
      }
      
      public function get visible() : Boolean
      {
         if(m_content)
         {
            return m_content.visible;
         }
         return false;
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_visible = param1;
         if(m_content)
         {
            m_content.visible = m_visible;
         }
      }
      
      public function abs_update() : void
      {
         if(m_resetAbsUpdate != null)
         {
            m_resetAbsUpdate();
         }
      }
      
      public function abs_addInit() : void
      {
      }
      
      public function abs_removeInit() : void
      {
      }
      
      public function set y(param1:Number) : void
      {
         m_y = param1;
         if(m_content)
         {
            m_content.y = m_y;
         }
      }
      
      public function set x(param1:Number) : void
      {
         m_x = param1;
         if(m_content)
         {
            m_content.x = m_x;
         }
      }
      
      public function pushMovingObject(param1:DisplayObject) : void
      {
         if(m_parentPanel)
         {
            m_parentPanel.pushMovingObject(param1);
         }
      }
      
      public function get content() : DisplayObject
      {
         return m_content;
      }
      
      public function get y() : Number
      {
         if(m_content)
         {
            return m_content.y;
         }
         return -1;
      }
      
      public function get x() : Number
      {
         if(m_content)
         {
            return m_content.x;
         }
         return -1;
      }
      
      protected function resetAfterLoad() : void
      {
         y = m_y;
         x = m_x;
         visible = m_visible;
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         if(m_isLoadSelf)
         {
            m_isReady = true;
            abs_initChildrenName();
            updateParams();
            dispatchEvent(new Event("complete"));
            if(m_isNeedUpdate)
            {
               abs_update();
            }
         }
      }
      
      protected function abs_initChildrenName() : void
      {
         if(m_isLoadSelf)
         {
            m_content = Global.g_ResourcesManager.getResForDisObj(m_className) as MovieClip;
         }
      }
      
      private function updateParams() : void
      {
         for(var _loc1_ in m_tempParamValueDic)
         {
            if(m_content.hasOwnProperty(_loc1_))
            {
               m_content[_loc1_] = m_tempParamValueDic[_loc1_];
               delete m_tempParamValueDic[_loc1_];
            }
            else
            {
               PromptControl.getInstance().debugText("没有属性" + _loc1_,1);
            }
         }
      }
      
      public function readyToUpdate(... rest) : void
      {
         if(m_isReady)
         {
            abs_update();
            m_isNeedUpdate = false;
         }
         else
         {
            m_isNeedUpdate = true;
         }
      }
   }
}

