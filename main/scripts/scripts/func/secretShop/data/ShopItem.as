package func.secretShop.data
{
   import ui.prompt.PromptControl;
   
   public class ShopItem
   {
      
      private var m_configId:int;
      
      private var m_buyed:Boolean;
      
      private var m_configDataItem:SecretShopConfigDataItem;
      
      public function ShopItem()
      {
         super();
      }
      
      public function get configDataItem() : SecretShopConfigDataItem
      {
         return m_configDataItem;
      }
      
      public function get buyed() : Boolean
      {
         return m_buyed;
      }
      
      public function set buyed(param1:Boolean) : void
      {
         m_buyed = param1;
      }
      
      public function get configId() : int
      {
         return m_configId;
      }
      
      public function set configId(param1:int) : void
      {
         m_configId = param1;
         m_configDataItem = SecretShopConfigData.getInstance().getItem(m_configId);
         if(m_configDataItem == null)
         {
            PromptControl.getInstance().debugText("葛滔啊，configId不对啊",1);
            m_configId = 1;
            m_configDataItem = SecretShopConfigData.getInstance().getItem(1);
         }
      }
   }
}

