package wx.skin
{
   import wx.component.StatelessType;
   import wx.core.EdgeMetrics;
   import wx.core.IStatefulSkin;
   
   public class StatefulSkinBase extends SkinBase implements IStatefulSkin
   {
      
      protected var m_skins:Array = [];
      
      private var m_edgeMetrics:EdgeMetrics;
      
      public function StatefulSkinBase()
      {
         super();
      }
      
      public function get edgeMetrics() : EdgeMetrics
      {
         if(Boolean(this.m_edgeMetrics))
         {
            return this.m_edgeMetrics;
         }
         this.m_edgeMetrics = new EdgeMetrics();
         return this.m_edgeMetrics;
      }
      
      public function updateDisplayList(param1:int, param2:int, param3:StatelessType) : void
      {
      }
   }
}

