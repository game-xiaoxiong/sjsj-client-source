package ui.commonComponent
{
   import flash.utils.Dictionary;
   
   public class CommonActivityControl
   {
      
      private var m_panelDic:Dictionary;
      
      private var m_needUpdateDic:Dictionary;
      
      private var m_outerNeedUpdateArr:Array = [];
      
      public function CommonActivityControl()
      {
         super();
      }
      
      public function abs_createPanel(param1:int) : CommonWindow
      {
         throw new Error("抽象类，需要重写");
      }
      
      public function getPanel(param1:int) : CommonWindow
      {
         if(m_panelDic == null)
         {
            m_panelDic = new Dictionary();
         }
         if(m_panelDic[param1] == null)
         {
            m_panelDic[param1] = abs_createPanel(param1);
         }
         return m_panelDic[param1];
      }
      
      public function updatePanel(param1:int, param2:Object = null) : void
      {
         getPanel(param1).readyToUpdateWhenMainData(param2);
      }
      
      public function closePanel(param1:int) : void
      {
         getPanel(param1).hide();
      }
      
      public function openPanel(param1:int, param2:Object = null) : void
      {
         getPanel(param1).readyToUpdateWhenMainData(param2);
         getPanel(param1).show();
      }
      
      public function pushOuterUI(param1:int, param2:CommonSubUI) : void
      {
         if(m_needUpdateDic == null)
         {
            m_needUpdateDic = new Dictionary();
         }
         m_needUpdateDic[param1] = param2;
         if(m_outerNeedUpdateArr[param1] == 1)
         {
            param2.readyToUpdate();
            m_outerNeedUpdateArr[param1] == 0;
         }
      }
      
      public function updateOuterUI(param1:int) : void
      {
         if(m_needUpdateDic == null)
         {
            m_needUpdateDic = new Dictionary();
         }
         if(m_needUpdateDic[param1])
         {
            (m_needUpdateDic[param1] as CommonSubUI).readyToUpdate();
         }
         else
         {
            m_outerNeedUpdateArr[param1] = 1;
         }
      }
   }
}

